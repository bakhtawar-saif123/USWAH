from app.adaptive.models import Answer, Candidate


def ans(code, trait, sub, rating):
    return Answer(code=code, trait=trait, sub_topic=sub, rating=rating)


def cand(code, trait, sub):
    return Candidate(code=code, trait=trait, sub_topic=sub)


class FakeLLM:
    """Returns a fixed reply, or raises."""
    def __init__(self, reply=None, error=None):
        self.reply, self.error, self.calls = reply, error, 0

    def chat_json(self, system, user, schema):
        self.calls += 1
        if self.error:
            raise self.error
        return self.reply
