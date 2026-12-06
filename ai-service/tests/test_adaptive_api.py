from fastapi.testclient import TestClient

from app.adaptive.llm import get_llm
from app.main import app
from tests.helpers import FakeLLM

client = TestClient(app)


def _a(code, trait, sub, rating):
    return {"code": code, "trait": trait, "sub_topic": sub, "rating": rating}


def test_stage1_endpoint():
    answers = [_a(f"AN-G{i}", "anger", None, 4) for i in range(1, 4)] + \
              [_a(f"ST-G{i}", "stress", None, 1) for i in range(1, 4)]
    r = client.post("/adaptive/stage1", json={"answers": answers})
    assert r.status_code == 200 and r.json()["main_traits"] == ["anger"]


def test_stage2_endpoint_falls_back_when_the_model_is_bad():
    app.dependency_overrides[get_llm] = lambda: FakeLLM({"code": "NOPE", "reason": "balance_coverage"})
    body = {"trait": "anger", "answered": [], "candidates": [
        {"code": "AN-PP-1", "trait": "anger", "sub_topic": "peer_pressure"},
        {"code": "AN-FC-1", "trait": "anger", "sub_topic": "family_conflicts"}]}
    r = client.post("/adaptive/stage2/next", json=body)
    app.dependency_overrides.clear()
    assert r.status_code == 200 and r.json()["source"] == "rules"


def test_stage2_rejects_another_traits_question():
    body = {"trait": "anger", "answered": [], "candidates": [
        {"code": "ST-FN-1", "trait": "stress", "sub_topic": "financial"}]}
    assert client.post("/adaptive/stage2/next", json=body).status_code == 422


def test_stage3_endpoint_returns_confirmation_text():
    answers = [_a(f"p{i}", "anger", "peer_pressure", 4) for i in range(4)] + \
              [_a(f"d{i}", "anger", "disrespect", 0) for i in range(4)]
    r = client.post("/adaptive/stage3", json={"trait": "anger", "answers": answers,
                                              "labels": {"peer_pressure": "Peer pressure & taunts"}})
    assert r.status_code == 200
    assert r.json()["confirmation_text"] == "Your answers point mostly to Peer pressure & taunts. Does this sound right?"


def test_classify_endpoint_stops_on_safety():
    app.dependency_overrides[get_llm] = lambda: FakeLLM({"label": "failure", "confidence": 0.9})
    r = client.post("/adaptive/classify-text", json={"text": "I want to kill myself", "allowed_labels": ["a", "b"]})
    app.dependency_overrides.clear()
    assert r.json()["safety_flag"] is True and r.json()["label"] is None


def test_stage1_accepts_the_database_trait_name_and_returns_impatience():
    for name in ("impatience", "patience"):
        answers = [_a(f"IM-G{i}", name, None, 4) for i in range(1, 8)] + \
                  [_a(f"ST-G{i}", "stress", None, 0) for i in range(1, 8)]
        r = client.post("/adaptive/stage1", json={"answers": answers})
        assert r.status_code == 200 and r.json()["main_traits"] == ["impatience"]
