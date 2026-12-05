from app.adaptive.freetext import classify
from app.adaptive.models import ClassifyRequest
from app.adaptive.safety import screen
from tests.helpers import FakeLLM

LABELS = ["peer_pressure", "family_conflicts", "disrespect", "failure"]


def r(text, **kw):
    return ClassifyRequest(text=text, allowed_labels=LABELS, **kw)


def test_safety_flag_stops_before_the_model_sees_anything():
    llm = FakeLLM({"label": "disrespect", "confidence": 0.9})
    out = classify(r("sometimes I feel like I want to die"), llm)
    assert out.safety_flag is True and out.label is None and llm.calls == 0


def test_safety_screen_catches_common_phrases_and_ignores_normal_anger():
    assert screen("I want to kill myself") and screen("I don't want to live anymore")
    assert screen("I have thoughts of self-harm") and screen("خودکشی")
    assert not screen("My brother keeps taking my things and I get so angry")
    assert not screen("I killed it in the exam, so proud")


def test_valid_label_is_returned_with_confidence():
    out = classify(r("my family argues about my studies every week"), FakeLLM({"label": "family_conflicts", "confidence": 0.82}))
    assert (out.label, out.confidence, out.source, out.safety_flag) == ("family_conflicts", 0.82, "llm", False)


def test_unclear_gives_no_label():
    out = classify(r("nothing really"), FakeLLM({"label": "unclear", "confidence": 0.9}))
    assert out.label is None


def test_label_outside_the_list_is_dropped():
    out = classify(r("text"), FakeLLM({"label": "something_else", "confidence": 0.9}))
    assert out.label is None and out.source == "none"


def test_bad_confidence_is_dropped_and_good_is_clamped():
    assert classify(r("text"), FakeLLM({"label": "failure", "confidence": "high"})).label is None
    assert classify(r("text"), FakeLLM({"label": "failure", "confidence": 3})).confidence == 1.0


def test_model_failure_or_no_model_gives_no_label():
    assert classify(r("text"), FakeLLM(error=ConnectionError("down"))).label is None
    assert classify(r("text"), None).label is None


def test_empty_text_never_calls_the_model():
    llm = FakeLLM({"label": "failure", "confidence": 0.9})
    assert classify(r("   "), llm).label is None and llm.calls == 0


def test_long_text_is_cut_to_500_characters_for_the_model():
    seen = {}

    class Spy(FakeLLM):
        def chat_json(self, system, user, schema):
            seen["user"] = user
            return {"label": "failure", "confidence": 0.8}

    classify(ClassifyRequest(text="a " * 250, allowed_labels=LABELS), Spy())
    assert "a " * 300 not in seen["user"]


def test_trait_hint_uses_trait_labels():
    out = classify(ClassifyRequest(text="deadlines are crushing me", allowed_labels=["anger", "impatience", "stress", "anxiety"],
                                   purpose="trait_hint"), FakeLLM({"label": "stress", "confidence": 0.9}))
    assert out.label == "stress"
