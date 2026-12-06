from typing import Optional

from fastapi import APIRouter, Depends

from app.adaptive import freetext, scoring, selector
from app.adaptive.llm import JsonLLM, get_llm
from app.adaptive.models import (
    ClassifyRequest, ClassifyResult, Stage1Request, Stage1Result,
    Stage2Request, Stage2Result, Stage3Request, Stage3Result,
)

router = APIRouter(prefix="/adaptive", tags=["adaptive"])


@router.post("/stage1", response_model=Stage1Result)
def stage1(req: Stage1Request) -> Stage1Result:
    """Main trait from the screening scenarios (7 per trait). Rules only, no AI."""
    return scoring.stage1(req)


@router.post("/stage2/next", response_model=Stage2Result)
def stage2_next(req: Stage2Request, llm: Optional[JsonLLM] = Depends(get_llm)) -> Stage2Result:
    """Next scored question for the main trait. The model picks an allowed id; a fixed rule is the fallback."""
    return selector.choose_next(req, llm)


@router.post("/stage3", response_model=Stage3Result)
def stage3(req: Stage3Request) -> Stage3Result:
    """Sub-topic ranking, tie-break need, focus and the fixed confirmation sentence. Rules only."""
    return scoring.stage3(req)


@router.post("/classify-text", response_model=ClassifyResult)
def classify_text(req: ClassifyRequest, llm: Optional[JsonLLM] = Depends(get_llm)) -> ClassifyResult:
    """Optional free text: safety check first, then a label from the fixed list or 'unclear'."""
    return freetext.classify(req, llm)
