from typing import Literal, Optional

from pydantic import BaseModel, Field, field_validator, model_validator

from app.adaptive.rules import MAX_RATING

# The trait is called Impatience. The database stores its code as 'patience' (issues.code), so 'patience'
# is also accepted on input and converted. This service always returns 'impatience'.
Trait = Literal["anger", "impatience", "stress", "anxiety"]


def normalize_trait(value):
    return "impatience" if value == "patience" else value


class Answer(BaseModel):
    """One answered scored scenario. Codes and numbers only: no question text, no user identity."""
    code: str
    trait: Trait
    sub_topic: Optional[str] = None
    rating: int = Field(ge=0, le=MAX_RATING)

    @field_validator("trait", mode="before")
    @classmethod
    def _trait(cls, v):
        return normalize_trait(v)


class Candidate(BaseModel):
    """An approved, scored, not-yet-asked question. The backend builds this list from the database."""
    code: str
    trait: Trait
    sub_topic: str

    @field_validator("trait", mode="before")
    @classmethod
    def _trait(cls, v):
        return normalize_trait(v)


# ---------------- Stage 1 ----------------
class Stage1Request(BaseModel):
    answers: list[Answer] = Field(min_length=1)          # the screening answers (7 per trait)
    hint_trait: Optional[Trait] = None                   # optional open-question hint, used only to order a close pair
    hint_confidence: float = Field(default=0.0, ge=0, le=1)

    @field_validator("hint_trait", mode="before")
    @classmethod
    def _hint(cls, v):
        return normalize_trait(v)


class TraitScore(BaseModel):
    trait: Trait
    points: int
    items: int
    pct: float


class Stage1Result(BaseModel):
    scores: list[TraitScore]
    main_traits: list[Trait]       # one trait, or two when the top two are close
    close: bool
    any_flagged: bool


# ---------------- Stage 2 ----------------
class Stage2Request(BaseModel):
    trait: Trait

    @field_validator("trait", mode="before")
    @classmethod
    def _trait(cls, v):
        return normalize_trait(v)

    answered: list[Answer] = []
    candidates: list[Candidate] = []
    allow_early_stop: bool = False
    # Optional per-assessment seed (the backend sends the assessment id). Same seed = same order,
    # so a person who reopens the assessment sees the same sequence. Absent = fixed sorted order.
    seed: Optional[str] = None

    @model_validator(mode="after")
    def _only_this_trait(self):
        if any(a.trait != self.trait for a in self.answered):
            raise ValueError("answered contains a question from another trait")
        if any(c.trait != self.trait for c in self.candidates):
            raise ValueError("candidates contain a question from another trait")
        if any(a.sub_topic is None for a in self.answered):
            raise ValueError("every answered question needs a sub_topic")
        return self


class Stage2Result(BaseModel):
    next_code: Optional[str]
    source: Literal["llm", "rules", "none"]
    reason: str
    can_stop_early: bool = False


# ---------------- Stage 3 ----------------
class TieBreakAnswer(BaseModel):
    sub_a: str
    sub_b: str
    choice: int = Field(ge=0, le=4)     # 0 A much more, 1 A a little, 2 about the same, 3 B a little, 4 B much more


class FreeTextOutcome(BaseModel):
    sub_topic: Optional[str] = None
    confidence: float = Field(default=0.0, ge=0, le=1)


class Stage3Request(BaseModel):
    trait: Trait

    @field_validator("trait", mode="before")
    @classmethod
    def _trait(cls, v):
        return normalize_trait(v)

    answers: list[Answer]                                 # the trait's scored answers, each with a sub_topic
    tie_breaks: list[TieBreakAnswer] = []
    free_text: Optional[FreeTextOutcome] = None
    rejected: list[str] = []                              # sub-topics the user said "no" to
    labels: dict[str, str] = {}                           # sub_topic code -> display name

    @model_validator(mode="after")
    def _check(self):
        if any(a.trait != self.trait for a in self.answers):
            raise ValueError("answers contain a question from another trait")
        return self


class SubTopicScore(BaseModel):
    sub_topic: str
    points: int
    items: int
    pct: float
    bonus_pct: float
    final_pct: float


class Stage3Result(BaseModel):
    ranking: list[SubTopicScore]
    focus: Optional[str]
    needs_tie_break: bool
    tie_pair: Optional[list[str]]
    no_clear_root_cause: bool
    enough_data: bool
    not_ranked: list[str]
    rejected: list[str]
    exhausted: bool
    confirmation_text: Optional[str]


# ---------------- Free text ----------------
class ClassifyRequest(BaseModel):
    text: str = Field(max_length=500)
    allowed_labels: list[str] = Field(min_length=2)       # the trait's sub-topic codes, or the four trait codes for a hint
    purpose: Literal["sub_topic", "trait_hint"] = "sub_topic"


class ClassifyResult(BaseModel):
    safety_flag: bool
    label: Optional[str]
    confidence: float
    source: Literal["llm", "none"]