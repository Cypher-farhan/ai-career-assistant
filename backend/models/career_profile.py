from pydantic import BaseModel, Field


class CareerProfile(BaseModel):

    name: str = Field(min_length=2)

    profession: str = Field(min_length=2)

    experience: float = Field(ge=0, le=60)

    skills: list[str] = Field(default_factory=list)

    target_role: str = ""

    learning_goal: str = ""