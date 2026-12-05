"""Stage 2: choose the next scored question for the main trait.

The model may only pick an id from the list the backend sends. If it is off, fails, or picks
anything else, a fixed rule decides. The model never writes or changes a question.
"""
import hashlib
import logging
from collections import defaultdict
from typing import Optional

from app.adaptive import rules
from app.adaptive.llm import JsonLLM
from app.adaptive.models import Stage2Request, Stage2Result
from app.adaptive.scoring import SubStats, leader_locked, sub_stats

log = logging.getLogger(__name__)

SYSTEM = (
    "You choose which question to ask next in a screening questionnaire. "
    "You may only choose an id from the allowed list. You never write, change or explain questions. "
    "Reply with JSON only."
)


def _ordered(req: Stage2Request) -> list:
    """Candidates in a fixed order (by code) when no seed is sent, or in a seeded order when it is.

    Seeded order = sort by SHA-256 of "<seed>|<code>". Any language can reproduce this (the backend does).
    """
    base = sorted(req.candidates, key=lambda c: c.code)
    if req.seed is None:
        return base
    return sorted(base, key=lambda c: hashlib.sha256(f"{req.seed}|{c.code}".encode("utf-8")).hexdigest())

def choose_next(req: Stage2Request, llm: Optional[JsonLLM]) -> Stage2Result:
    if not req.candidates:
        return Stage2Result(next_code=None, source="none", reason="all_questions_answered")

    stats = sub_stats(req.answered, req.candidates)

    if req.allow_early_stop and leader_locked(stats):
        return Stage2Result(next_code=None, source="none", reason="leader_cannot_be_caught",
                            can_stop_early=True)

    if llm is not None:
        picked = _ask_llm(req, stats, llm)
        if picked is not None:
            return picked
    return _rules_pick(req, stats)


def _rules_pick(req: Stage2Request, stats: dict[str, SubStats]) -> Stage2Result:
    """Fixed fallback: the sub-topic with the fewest answers first, so every sub-topic is judged fairly."""
    by_sub = defaultdict(list)
    for c in _ordered(req):
        by_sub[c.sub_topic].append(c)
    sub = min(by_sub, key=lambda s: (stats[s].answered, -stats[s].pct_now, s))
    return Stage2Result(next_code=by_sub[sub][0].code, source="rules", reason="fewest_answers_first")


def _ask_llm(req: Stage2Request, stats: dict[str, SubStats], llm: JsonLLM) -> Optional[Stage2Result]:
    allowed = {c.code for c in req.candidates}
    # The model only chooses the question. The reason is worked out from the numbers (see _reason_for),
    # so a small model cannot mislabel it.
    schema = {
        "type": "object",
        "properties": {"code": {"type": "string", "enum": sorted(allowed)}},
        "required": ["code"],
        "additionalProperties": False,
    }
    standings = "\n".join(
        f"- {s.sub_topic}: score {s.pct_now:.0f}%, answered {s.answered}, left {s.remaining}"
        for s in sorted(stats.values(), key=lambda s: (-s.pct_now, s.sub_topic))
    )
    options = "\n".join(f"- {c.code} (sub-topic: {c.sub_topic})" for c in _ordered(req))
    user = (
        f"Trait: {req.trait}\n"
        f"Sub-topic standings so far:\n{standings}\n\n"
        f"Allowed questions:\n{options}\n\n"
        "Pick one allowed question. If the two highest sub-topics are close, pick a question from one of them "
        "to help separate them. Otherwise pick from the sub-topic with the fewest answers. "
        "Reply as JSON: {\"code\": ...}."
    )
    try:
        raw = llm.chat_json(SYSTEM, user, schema)
    except Exception:
        log.warning("LLM call failed, using the fixed rule")   # nothing from the request is logged
        return None
    code = raw.get("code")
    if code not in allowed:
        log.warning("LLM reply rejected by the validator, using the fixed rule")
        return None
    return Stage2Result(next_code=code, source="llm", reason=_reason_for(code, req, stats))


def _reason_for(code: str, req: Stage2Request, stats: dict[str, SubStats]) -> str:
    """Why this question helps, decided by the numbers and not by the model.

    separate_leaders: the top two sub-topics are within the tie margin and the pick belongs to one of them.
    balance_coverage: the pick belongs to the sub-topic with the fewest answers.
    model_choice:     any other valid pick.
    """
    pick = next(c for c in req.candidates if c.code == code)
    ranked = sorted((s for s in stats.values() if s.answered > 0), key=lambda s: (-s.pct_now, s.sub_topic))
    if len(ranked) >= 2 and ranked[0].pct_now - ranked[1].pct_now <= rules.TIE_PCT + 1e-9:
        if pick.sub_topic in (ranked[0].sub_topic, ranked[1].sub_topic):
            return "separate_leaders"
    fewest = min(s.answered for s in stats.values() if s.remaining > 0)
    if stats[pick.sub_topic].answered == fewest:
        return "balance_coverage"
    return "model_choice"