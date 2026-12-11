from fastapi import APIRouter
from models.career_profile import CareerProfile

router = APIRouter(tags=["Career Profile"])


profile_data = CareerProfile(
    name="Demo User",
    profession="Flutter Developer",
    experience=2,
    skills=["Flutter", "Dart"],
    target_role="AI Developer",
    learning_goal="Generative AI"
)


@router.get("/profile", response_model=CareerProfile)
def get_profile():
    return profile_data


@router.post("/profile")
def save_profile(profile: CareerProfile):

    global profile_data

    profile_data = profile

    return {
        "status": True,
        "message": "Profile saved successfully",
        "data": profile_data.model_dump()
    }