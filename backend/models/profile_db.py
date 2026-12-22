from sqlalchemy import Column, Integer, String, Float, JSON

from database.connection import Base


class ProfileDB(Base):

    __tablename__ = "career_profiles"

    id = Column(
        Integer,
        primary_key=True,
        index=True
    )

    name = Column(String, nullable=False)

    profession = Column(String, nullable=False)

    experience = Column(Float, nullable=False)

    skills = Column(JSON, default=list)

    target_role = Column(String, default="")

    learning_goal = Column(String, default="")