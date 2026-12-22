from pydantic import BaseModel, Field, ConfigDict


class CareerProfile(BaseModel):

    model_config = ConfigDict(
        from_attributes=True
    )

    name: str = Field(min_length=2)

    profession: str = Field(min_length=2)

    experience: float = Field(ge=0, le=60)

    skills: list[str] = Field(default_factory=list)

    target_role: str = ""

    learning_goal: str = ""