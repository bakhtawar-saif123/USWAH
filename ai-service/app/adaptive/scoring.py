"""Rule-based scoring. No AI here: the numbers decide, as in the questionnaire."""
from collections import defaultdict
from dataclasses import dataclass

from app.adaptive import rules
from app.adaptive.models import (
    Answer, Candidate, Stage1Request, Stage1Result, Stage3Request, Stage3Result,
    SubTopicScore, TraitScore,
)

_EPS = 1e-9


def _ratio(points: int, items: int) -> float:
    return points / (rules.MAX_RATING * items) if items else 0.0


def _pct(points: int, items: int) -> float:
    return _ratio(points, items) * 100


# ---------------- Stage 1: find the main trait ----------------
def stage1(req: Stage1Request) -> Stage1Result:
    totals: dict[str, list[int]] = defaultdict(lambda: [0, 0])
    for a in req.answers:
        totals[a.trait][0] += a.rating
        totals[a.trait][1] += 1

    rows = sorted(
        ((t, p, n, _pct(p, n)) for t, (p, n) in totals.items()),
        key=lambda r: (-r[3], rules.TRAIT_ORDER.index(r[0])),
    )
    scores = [TraitScore(trait=t, points=p, items=n, pct=round(pc, 1)) for t, p, n, pc in rows]

    close = len(rows) >= 2 and rows[0][3] - rows[1][3] <= rules.STAGE1_CLOSE_PCT + _EPS
    main = [rows[0][0]]
    if close:
        main = [rows[0][0], rows[1][0]]
        # The open-question hint may only decide the order of a close pair. The scores decide everything else.
        if req.hint_trait == main[1] and req.hint_confidence >= rules.FREE_TEXT_MIN_CONFIDENCE:
            main.reverse()

    any_flagged = any(_ratio(p, n) >= rules.STAGE1_FLAG_RATIO - _EPS for _, p, n, _ in rows)
    return Stage1Result(scores=scores, main_traits=main, close=close, any_flagged=any_flagged)


# ---------------- shared sub-topic numbers ----------------
@dataclass
class SubStats:
    sub_topic: str
    points: int = 0
    answered: int = 0
    remaining: int = 0

    @property
    def pct_now(self) -> float:
        return _pct(self.points, self.answered)


def sub_stats(answers: list[Answer], candidates: list[Candidate] = ()) -> dict[str, SubStats]:
    out: dict[str, SubStats] = {}
    for a in answers:
        if a.sub_topic is None:
            continue
        s = out.setdefault(a.sub_topic, SubStats(a.sub_topic))
        s.points += a.rating
        s.answered += 1
    for c in candidates:
        s = out.setdefault(c.sub_topic, SubStats(c.sub_topic))
        s.remaining += 1
    return out


def leader_locked(stats: dict[str, SubStats]) -> bool:
    """True when asking the remaining questions could not change the result.

    The leader's lowest possible final score must beat every other sub-topic's highest possible
    final score by more than the tie margin, and must clear the 'no clear root cause' line.
    Then the full questionnaire would give the same focus, with no tie-break needed.
    """
    rows = [s for s in stats.values() if s.answered + s.remaining > 0]
    if len(rows) < 2:
        return False

    def floor(s: SubStats) -> float:
        return _pct(s.points, s.answered + s.remaining)

    def ceiling(s: SubStats) -> float:
        total = s.answered + s.remaining
        return (s.points + rules.MAX_RATING * s.remaining) / (rules.MAX_RATING * total) * 100

    leader = max(rows, key=lambda s: (floor(s), s.sub_topic))
    if leader.answered < rules.MIN_ITEMS_PER_SUBTOPIC:
        return False
    if floor(leader) < rules.NO_CLEAR_ROOT_CAUSE_PCT - _EPS:
        return False
    return all(floor(leader) > ceiling(o) + rules.TIE_PCT + _EPS for o in rows if o is not leader)


# ---------------- Stage 3: find the sub-topic ----------------
def _humanize(code: str) -> str:
    return code.replace("_", " ").strip().capitalize()


def stage3(req: Stage3Request) -> Stage3Result:
    stats = sub_stats(req.answers)
    ft = req.free_text
    use_bonus = (
        ft is not None and ft.sub_topic is not None
        and ft.confidence >= rules.FREE_TEXT_MIN_CONFIDENCE
    )

    rows, not_ranked = [], []
    for s in stats.values():
        if s.answered < rules.MIN_ITEMS_PER_SUBTOPIC:
            not_ranked.append(s.sub_topic)
            continue
        base = s.pct_now
        bonus = rules.FREE_TEXT_BONUS_PCT if use_bonus and ft.sub_topic == s.sub_topic else 0.0
        rows.append({"s": s, "base": base, "bonus": bonus, "final": min(100.0, base + bonus)})
    rows.sort(key=lambda r: (-r["final"], r["s"].sub_topic))

    needs_tie, tie_pair = False, None
    if len(rows) >= 2 and rows[0]["final"] - rows[1]["final"] <= rules.TIE_PCT + _EPS:
        a, b = rows[0]["s"].sub_topic, rows[1]["s"].sub_topic
        tb = next((t for t in req.tie_breaks if {t.sub_a, t.sub_b} == {a, b}), None)
        if tb is None:
            needs_tie, tie_pair = True, [a, b]
        elif tb.choice != 2:
            preferred = tb.sub_a if tb.choice < 2 else tb.sub_b
            if preferred == b:
                rows[0], rows[1] = rows[1], rows[0]

    no_clear = bool(rows) and rows[0]["final"] < rules.NO_CLEAR_ROOT_CAUSE_PCT - _EPS

    focus, exhausted = None, False
    if rows and not needs_tie and not no_clear:
        focus = next((r["s"].sub_topic for r in rows if r["s"].sub_topic not in req.rejected), None)
        exhausted = focus is None

    text = None
    if focus is not None:
        text = rules.CONFIRM_TEXT.format(label=req.labels.get(focus, _humanize(focus)))

    ranking = [
        SubTopicScore(
            sub_topic=r["s"].sub_topic, points=r["s"].points, items=r["s"].answered,
            pct=round(r["base"], 1), bonus_pct=round(r["bonus"], 1), final_pct=round(r["final"], 1),
        )
        for r in rows
    ]
    return Stage3Result(
        ranking=ranking, focus=focus, needs_tie_break=needs_tie, tie_pair=tie_pair,
        no_clear_root_cause=no_clear, enough_data=bool(rows), not_ranked=sorted(not_ranked),
        rejected=list(req.rejected), exhausted=exhausted, confirmation_text=text,
    )
