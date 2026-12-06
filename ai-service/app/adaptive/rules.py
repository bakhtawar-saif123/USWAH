"""Numbers for the adaptive assessment.

Source: Uswah Final Assessment Questionnaire and decision D21 in docs/DECISIONS.md.
All values are proposals: the clinician reviews them and the pilot calibrates them.
"""

MAX_RATING = 4                      # every scored scenario is rated 0..4
TRAIT_ORDER = ("anger", "impatience", "stress", "anxiety")

# Stage 1 (screening: 7 scenarios per trait). Scores are compared as a share of the maximum, so the
# number of scenarios can change without changing the code.
# 5/12 was proposed for 3 scenarios; the clinician must confirm it for 7.
STAGE1_FLAG_RATIO = 5 / 12          # flag a trait at 41.7% of its maximum
STAGE1_CLOSE_PCT = 10.0             # top two traits within 10 percentage points: continue with both

# Stage 2 / 3 (sub-topics)
MIN_ITEMS_PER_SUBTOPIC = 3          # rank a sub-topic only after this many answers
NO_CLEAR_ROOT_CAUSE_PCT = 37.5      # best sub-topic below this: no clear root cause (6 of 16)
TIE_PCT = 12.5                      # top two within this: ask one tie-break pair (2 of 16)

# Optional free text
MAX_TEXT_CHARS = 500
FREE_TEXT_MIN_CONFIDENCE = 0.7
FREE_TEXT_BONUS_PCT = 12.5          # questionnaire: +2 of 16 points

CONFIRM_TEXT = "Your answers point mostly to {label}. Does this sound right?"
