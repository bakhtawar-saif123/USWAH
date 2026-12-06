import hashlib

from app.adaptive.models import Stage2Request
from app.adaptive.selector import choose_next
from tests.helpers import FakeLLM, ans, cand


def req(**kw):
    base = dict(
        trait="anger",
        answered=[ans("a1", "anger", "peer_pressure", 3), ans("b1", "anger", "family_conflicts", 1)],
        candidates=[cand("a2", "anger", "peer_pressure"), cand("a3", "anger", "peer_pressure"),
                    cand("b2", "anger", "family_conflicts"), cand("c1", "anger", "disrespect")],
    )
    base.update(kw)
    return Stage2Request(**base)


def test_valid_model_pick_is_used():
    llm = FakeLLM({"code": "b2"})
    r = choose_next(req(), llm)
    assert (r.next_code, r.source) == ("b2", "llm")
    assert llm.calls == 1


def test_pick_outside_the_allowed_list_is_rejected():
    r = choose_next(req(), FakeLLM({"code": "MADE_UP"}))
    assert r.source == "rules"
    assert r.next_code == "c1"                            # sub-topic with the fewest answers (none yet)


def test_pick_of_an_already_answered_question_is_rejected():
    r = choose_next(req(), FakeLLM({"code": "a1"}))
    assert r.source == "rules"


def test_reason_from_the_model_is_ignored_and_computed_from_the_numbers():
    # leaders are 75% vs 25% (not close), so "separate_leaders" must never be reported, whatever the model says
    r = choose_next(req(), FakeLLM({"code": "a2", "reason": "separate_leaders"}))
    assert r.source == "llm" and r.reason == "model_choice"
    r = choose_next(req(), FakeLLM({"code": "c1", "reason": "separate_leaders"}))
    assert r.reason == "balance_coverage"                 # disrespect has the fewest answers


def test_reason_is_separate_leaders_only_when_the_top_two_are_close():
    close = req(answered=[ans("a1", "anger", "peer_pressure", 3), ans("a0", "anger", "peer_pressure", 3),
                          ans("b1", "anger", "family_conflicts", 3), ans("b0", "anger", "family_conflicts", 2),
                          ans("c0", "anger", "disrespect", 0)])          # 75.0% vs 62.5% vs 0%
    assert choose_next(close, FakeLLM({"code": "b2"})).reason == "separate_leaders"
    assert choose_next(close, FakeLLM({"code": "a2"})).reason == "separate_leaders"
    # a pick from the third sub-topic is not separating the leaders
    assert choose_next(close, FakeLLM({"code": "c1"})).reason == "balance_coverage"


def test_model_failure_falls_back_quietly():
    r = choose_next(req(), FakeLLM(error=TimeoutError("slow")))
    assert r.source == "rules" and r.next_code is not None


def test_no_model_uses_rules():
    r = choose_next(req(), None)
    assert r.source == "rules" and r.reason == "fewest_answers_first"


def test_rules_balance_sub_topics_then_prefer_higher_score():
    # peer_pressure and family_conflicts have 1 answer each; disrespect has 0 -> disrespect first
    assert choose_next(req(), None).next_code == "c1"
    # once disrespect is answered too, the higher score goes first among equals
    r = choose_next(req(answered=[ans("a1", "anger", "peer_pressure", 3), ans("b1", "anger", "family_conflicts", 1),
                                  ans("c0", "anger", "disrespect", 2)],
                     candidates=[cand("a2", "anger", "peer_pressure"), cand("b2", "anger", "family_conflicts"),
                                 cand("c1", "anger", "disrespect")]), None)
    assert r.next_code == "a2"


def test_no_candidates_means_done_and_model_is_not_called():
    llm = FakeLLM({"code": "x", "reason": "balance_coverage"})
    r = choose_next(req(candidates=[]), llm)
    assert r.next_code is None and r.source == "none" and llm.calls == 0


def test_early_stop_only_when_allowed_and_locked():
    answered = [ans(f"a{i}", "anger", "peer_pressure", 4) for i in range(4)] + \
               [ans(f"b{i}", "anger", "family_conflicts", 0) for i in range(3)]
    cands = [cand("b9", "anger", "family_conflicts")]
    off = choose_next(Stage2Request(trait="anger", answered=answered, candidates=cands), None)
    assert off.next_code == "b9" and off.can_stop_early is False
    on = choose_next(Stage2Request(trait="anger", answered=answered, candidates=cands, allow_early_stop=True), None)
    assert on.next_code is None and on.can_stop_early is True


def test_another_traits_question_is_refused():
    try:
        req(candidates=[cand("s1", "stress", "work")])
    except ValueError:
        return
    raise AssertionError("a question from another trait must be refused")

# ---------- seeded order: same assessment id = same sequence, different ids = different sequences ----------
def seeded(seed):
    return Stage2Request(trait="anger", seed=seed, answered=[],
                         candidates=[cand(f"q{i}", "anger", "peer_pressure") for i in range(1, 9)])


def spec_order(seed, codes):
    """The contract with the backend: sort by SHA-256 of '<seed>|<code>'."""
    return sorted(sorted(codes), key=lambda c: hashlib.sha256(f"{seed}|{c}".encode("utf-8")).hexdigest())


def test_no_seed_means_sorted_by_code():
    assert choose_next(seeded(None), None).next_code == "q1"


def test_same_seed_gives_the_same_question():
    assert choose_next(seeded("assessment-1"), None).next_code == choose_next(seeded("assessment-1"), None).next_code


def test_different_seeds_give_different_orders():
    picks = {choose_next(seeded(f"assessment-{i}"), None).next_code for i in range(12)}
    assert len(picks) > 1


def test_rule_pick_follows_the_documented_hash_order():
    codes = [f"q{i}" for i in range(1, 9)]
    for seed in ("a", "assessment-7", "3f2b9c1e-0000-4000-8000-000000000001"):
        assert choose_next(seeded(seed), None).next_code == spec_order(seed, codes)[0]


def test_seed_orders_the_options_shown_to_the_model():
    seen = {}

    class Spy(FakeLLM):
        def chat_json(self, system, user, schema):
            seen["lines"] = [l for l in user.splitlines() if l.startswith("- q")]
            return {"code": "q3"}

    choose_next(seeded("assessment-7"), Spy())
    shown = [l.split()[1] for l in seen["lines"]]
    assert shown == spec_order("assessment-7", [f"q{i}" for i in range(1, 9)])


def test_seed_never_adds_or_removes_questions():
    r = choose_next(seeded("anything"), FakeLLM({"code": "MADE_UP"}))
    assert r.source == "rules" and r.next_code in {f"q{i}" for i in range(1, 9)}
