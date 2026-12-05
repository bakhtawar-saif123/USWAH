"""A small safety screen for free text. It runs BEFORE any text reaches a model.

This is a safeguard, not the safety protocol. The clinician-approved protocol (and the two direct
safety questions) decide what the app does. The phrase lists are a starting point: a clinician and
native speakers of English, Urdu and Roman Urdu must review and extend them before any pilot.
Matching is deliberately sensitive: a false alarm only shows support guidance, a miss is worse.
"""
import re

_PATTERNS = [
    # English: thoughts of ending life or self-harm
    r"\bkill(ing)? my ?self\b", r"\bend(ing)? my (own )?life\b", r"\bend it all\b",
    r"\b(want|wanna|wish) (to|i (was|were)) (die|dead)\b", r"\bwant to die\b", r"\bsuicid",
    r"\b(hurt|harm|cut)(ting)? my ?self\b", r"\bself[- ]?harm\b",
    r"\b(don'?t|do not|dont) want to (live|be here|be alive)\b", r"\bbetter off dead\b",
    r"\bno (reason|point) (to|in) (live|living|going on)\b", r"\bnot worth living\b",
    # English: thoughts of seriously harming someone else
    r"\bkill (him|her|them|someone|somebody|everyone|my \w+)\b",
    r"\b(hurt|harm) (him|her|them|someone|somebody|everyone) (badly|seriously)\b",
    # Roman Urdu (starter list)
    r"\bkhud ?kushi\b", r"\bmarna chahta\b", r"\bmarna chahti\b", r"\bjeena nahi chahta\b",
    r"\bjeena nahi chahti\b", r"\bzindagi khatam\b",
    # Urdu script (starter list)
    "خودکشی", "مرنا چاہتا", "مرنا چاہتی", "جینا نہیں چاہتا", "جینا نہیں چاہتی",
]
_COMPILED = [re.compile(p, re.IGNORECASE) if p.isascii() else re.compile(re.escape(p)) for p in _PATTERNS]


def screen(text: str) -> bool:
    """True if the text should stop the flow and show support guidance."""
    t = text.replace("\u2019", "'").replace("\u2018", "'")
    t = " ".join(t.split())
    return any(p.search(t) for p in _COMPILED)
