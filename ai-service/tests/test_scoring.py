from app.adaptive.models import (
    FreeTextOutcome, Stage1Request, Stage3Request, TieBreakAnswer,
)
from app.adaptive.scoring import leader_locked, stage1, stage3, sub_stats
from tests.helpers import ans, cand


def screening(an, im, st, ax):
    out = []
    for trait, vals in (("anger", an), ("impatience", im), ("stress", st), ("anxiety", ax)):
        for i, v in enumerate(vals, 1):
            out.append(ans(f"{trait[:2]}-G{i}", trait, None, v))
    return out


# ---------- Stage 1 ----------
def test_stage1_picks_highest_trait():
    r = stage1(Stage1Request(answers=screening([4, 4, 3], [1, 0, 1], [2, 1, 1], [0, 1, 0])))
    assert r.main_traits == ["anger"]
    assert r.close is False
    assert r.any_flagged is True
    assert r.scores[0].points == 11 and r.scores[0].pct == 91.7


def test_stage1_close_pair_continues_with_both():
    r = stage1(Stage1Request(answers=screening([3, 3, 3], [1, 1, 1], [3, 3, 2], [0, 0, 0])))
    assert r.close is True
    assert r.main_traits == ["anger", "stress"]          # 75.0 vs 66.7: within 10 points


def test_stage1_hint_only_orders_a_close_pair():
    base = screening([3, 3, 3], [1, 1, 1], [3, 3, 2], [0, 0, 0])
    r = stage1(Stage1Request(answers=base, hint_trait="stress", hint_confidence=0.9))
    assert r.main_traits == ["stress", "anger"]
    r = stage1(Stage1Request(answers=base, hint_trait="stress", hint_confidence=0.4))
    assert r.main_traits == ["anger", "stress"]          # low confidence: ignored


def test_stage1_hint_cannot_override_a_clear_winner():
    base = screening([4, 4, 4], [0, 0, 0], [1, 1, 1], [0, 0, 0])
    r = stage1(Stage1Request(answers=base, hint_trait="stress", hint_confidence=0.95))
    assert r.main_traits == ["anger"]


def test_stage1_not_flagged_when_all_low():
    r = stage1(Stage1Request(answers=screening([1, 1, 1], [0, 1, 0], [1, 0, 1], [0, 0, 1])))
    assert r.any_flagged is False                         # best is 3 of 12, below 5 of 12


# ---------- Stage 3 (numbers match the query 7c test in the repo) ----------
def anger_answers():
    a = []
    a += [ans(f"pp{i}", "anger", "peer_pressure", 3) for i in range(6)]          # 18 / 24 = 75.0
    a += [ans(f"fc{i}", "anger", "family_conflicts", 3) for i in range(4)]
    a += [ans(f"fcn{i}", "anger", "family_conflicts", 2) for i in range(2)]      # 16 / 24 = 66.7
    a += [ans(f"du{i}", "anger", "disrespect", 1) for i in range(6)]             # 6 / 24 = 25.0
    a += [ans(f"fl{i}", "anger", "failure", 2) for i in range(2)]                # only 2 answers
    return a


def test_stage3_percentages_and_minimum_items():
    r = stage3(Stage3Request(trait="anger", answers=anger_answers()))
    got = {x.sub_topic: (x.points, x.items, x.pct) for x in r.ranking}
    assert got == {"peer_pressure": (18, 6, 75.0), "family_conflicts": (16, 6, 66.7), "disrespect": (6, 6, 25.0)}
    assert r.not_ranked == ["failure"]                   # fewer than 3 answers: not ranked
    assert r.enough_data is True


def test_stage3_close_top_two_needs_tie_break():
    r = stage3(Stage3Request(trait="anger", answers=anger_answers()))
    assert r.needs_tie_break is True                      # 75.0 - 66.7 = 8.3, within 12.5
    assert r.tie_pair == ["peer_pressure", "family_conflicts"]
    assert r.focus is None and r.confirmation_text is None


def test_stage3_tie_break_decides_even_against_the_scores():
    tb = TieBreakAnswer(sub_a="peer_pressure", sub_b="family_conflicts", choice=4)   # B much more
    r = stage3(Stage3Request(trait="anger", answers=anger_answers(), tie_breaks=[tb]))
    assert r.needs_tie_break is False
    assert r.focus == "family_conflicts"
    # reversed A/B order is matched too
    tb2 = TieBreakAnswer(sub_a="family_conflicts", sub_b="peer_pressure", choice=0)  # family much more
    r = stage3(Stage3Request(trait="anger", answers=anger_answers(), tie_breaks=[tb2]))
    assert r.focus == "family_conflicts"


def test_stage3_about_the_same_keeps_score_order():
    tb = TieBreakAnswer(sub_a="peer_pressure", sub_b="family_conflicts", choice=2)
    r = stage3(Stage3Request(trait="anger", answers=anger_answers(), tie_breaks=[tb]))
    assert r.needs_tie_break is False and r.focus == "peer_pressure"


def test_stage3_clear_winner_and_confirmation_text():
    a = [ans(f"pp{i}", "anger", "peer_pressure", 4) for i in range(4)]
    a += [ans(f"du{i}", "anger", "disrespect", 1) for i in range(4)]
    r = stage3(Stage3Request(trait="anger", answers=a, labels={"peer_pressure": "Peer pressure & taunts"}))
    assert r.focus == "peer_pressure" and r.needs_tie_break is False
    assert r.confirmation_text == "Your answers point mostly to Peer pressure & taunts. Does this sound right?"


def test_stage3_confirmation_uses_readable_name_when_no_label_given():
    a = [ans(f"pp{i}", "anger", "peer_pressure", 4) for i in range(4)] + \
        [ans(f"du{i}", "anger", "disrespect", 0) for i in range(4)]
    r = stage3(Stage3Request(trait="anger", answers=a))
    assert r.confirmation_text == "Your answers point mostly to Peer pressure. Does this sound right?"


def test_stage3_user_says_no_moves_to_next_and_remembers():
    a = [ans(f"pp{i}", "anger", "peer_pressure", 4) for i in range(4)]
    a += [ans(f"fc{i}", "anger", "family_conflicts", 2) for i in range(4)]
    a += [ans(f"du{i}", "anger", "disrespect", 0) for i in range(4)]
    r = stage3(Stage3Request(trait="anger", answers=a, rejected=["peer_pressure"]))
    assert r.focus == "family_conflicts"
    assert r.rejected == ["peer_pressure"]
    r = stage3(Stage3Request(trait="anger", answers=a, rejected=["peer_pressure", "family_conflicts", "disrespect"]))
    assert r.focus is None and r.exhausted is True


def test_stage3_no_clear_root_cause_below_37_5_percent():
    a = [ans(f"x{i}", "anger", s, 1) for s in ("a", "b", "c", "d") for i in range(4)]   # every sub-topic 25%
    r = stage3(Stage3Request(trait="anger", answers=a))
    assert r.no_clear_root_cause is True and r.focus is None


def test_stage3_free_text_bonus_needs_confidence():
    a = [ans(f"a{i}", "stress", "work", 2) for i in range(4)] + \
        [ans(f"b{i}", "stress", "money", 2) for i in range(4)] + \
        [ans(f"c{i}", "stress", "family", 1) for i in range(4)]
    low = stage3(Stage3Request(trait="stress", answers=a, free_text=FreeTextOutcome(sub_topic="money", confidence=0.6)))
    assert all(x.bonus_pct == 0 for x in low.ranking)
    high = stage3(Stage3Request(trait="stress", answers=a, free_text=FreeTextOutcome(sub_topic="money", confidence=0.7),
                                tie_breaks=[TieBreakAnswer(sub_a="work", sub_b="money", choice=2)]))
    money = next(x for x in high.ranking if x.sub_topic == "money")
    assert money.bonus_pct == 12.5 and money.final_pct == 62.5
    assert high.focus == "money"                          # bonus broke the near-tie


def test_stage3_anger_and_stress_use_the_same_percentage_scale():
    anger = [ans(f"a{i}", "anger", "x", 3) for i in range(6)] + [ans(f"b{i}", "anger", "y", 0) for i in range(6)]
    stress = [ans(f"a{i}", "stress", "x", 3) for i in range(4)] + [ans(f"b{i}", "stress", "y", 0) for i in range(4)]
    ra = stage3(Stage3Request(trait="anger", answers=anger))
    rs = stage3(Stage3Request(trait="stress", answers=stress))
    assert ra.ranking[0].pct == rs.ranking[0].pct == 75.0


# ---------- early stop ----------
def test_leader_locked_when_remaining_cannot_change_the_result():
    answered = [ans(f"a{i}", "stress", "work", 4) for i in range(4)] + [ans(f"b{i}", "stress", "money", 0) for i in range(3)]
    left = [cand("b4", "stress", "money")]
    assert leader_locked(sub_stats(answered, left)) is True


def test_leader_not_locked_when_it_could_still_be_caught():
    answered = [ans(f"a{i}", "stress", "work", 3) for i in range(3)] + [ans(f"b{i}", "stress", "money", 2) for i in range(3)]
    left = [cand("a4", "stress", "work"), cand("b4", "stress", "money")]
    assert leader_locked(sub_stats(answered, left)) is False


def test_leader_not_locked_without_enough_answers():
    answered = [ans("a1", "stress", "work", 4), ans("a2", "stress", "work", 4)]
    left = [cand(f"a{i}", "stress", "work") for i in range(3, 5)] + [cand(f"b{i}", "stress", "money") for i in range(1, 5)]
    assert leader_locked(sub_stats(answered, left)) is False


# ---------- trait name: the trait is Impatience; the database code is 'patience' and is accepted too ----------
def test_patience_from_the_database_is_accepted_and_returned_as_impatience():
    answers = [ans(f"IM-G{i}", "patience", None, 4) for i in range(1, 8)] + \
              [ans(f"ST-G{i}", "stress", None, 0) for i in range(1, 8)]
    r = stage1(Stage1Request(answers=answers))
    assert r.main_traits == ["impatience"]
    assert r.scores[0].trait == "impatience" and r.scores[0].items == 7 and r.scores[0].pct == 100.0


def test_impatience_works_as_is():
    answers = [ans(f"IM-G{i}", "impatience", None, 4) for i in range(1, 8)] + \
              [ans(f"ST-G{i}", "stress", None, 0) for i in range(1, 8)]
    assert stage1(Stage1Request(answers=answers)).main_traits == ["impatience"]


def test_hint_accepts_either_spelling():
    base = [ans(f"IM-G{i}", "impatience", None, 3) for i in range(1, 8)] + \
           [ans(f"ST-G{i}", "stress", None, 3) for i in range(1, 7)] + [ans("ST-G7", "stress", None, 2)]
    r = stage1(Stage1Request(answers=base, hint_trait="patience", hint_confidence=0.9))
    assert r.close is True and r.main_traits[0] == "impatience"


def test_stage1_works_with_seven_scenarios_per_trait():
    def seven(trait, v):
        return [ans(f"{trait[:2]}-G{i}", trait, None, v) for i in range(1, 8)]
    r = stage1(Stage1Request(answers=seven("anger", 4) + seven("impatience", 1) + seven("stress", 2) + seven("anxiety", 0)))
    assert r.main_traits == ["anger"] and r.close is False and r.any_flagged is True
    assert r.scores[0].points == 28 and r.scores[0].items == 7 and r.scores[0].pct == 100.0


def test_stage1_not_flagged_when_seven_low_answers():
    def seven(trait, v):
        return [ans(f"{trait[:2]}-G{i}", trait, None, v) for i in range(1, 8)]
    r = stage1(Stage1Request(answers=seven("anger", 1) + seven("impatience", 0) + seven("stress", 1) + seven("anxiety", 0)))
    assert r.any_flagged is False                         # 7 of 28 = 25%, below 41.7%


def test_stage2_and_stage3_accept_patience_too():
    from app.adaptive.models import Stage2Request
    r2 = Stage2Request(trait="patience", answered=[ans("a", "patience", "waiting", 2)],
                       candidates=[cand("b", "patience", "waiting")])
    assert r2.trait == "impatience" and r2.answered[0].trait == "impatience" and r2.candidates[0].trait == "impatience"
    r3 = Stage3Request(trait="patience", answers=[ans("a", "impatience", "waiting", 2)])
    assert r3.trait == "impatience"
