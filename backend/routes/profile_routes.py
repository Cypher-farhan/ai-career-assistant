from fastapi import APIRouter, HTTPException
from models.career_profile import CareerProfile

router = APIRouter(tags=["Career Profile"])

profile_data: CareerProfile | None = CareerProfile(
    name="Demo User",
    profession="Flutter Developer",
    experience=2,
    skills=["Flutter", "Dart"],
    target_role="AI Developer",
    learning_goal="Generative AI"
)


# READ PROFILE
@router.get("/profile", response_model=CareerProfile)
def get_profile():

    if profile_data is None:
        raise HTTPException(
            status_code=404,
            detail="Profile not found"
        )

    return profile_data


# CREATE PROFILE
@router.post("/profile", status_code=201)
def create_profile(profile: CareerProfile):

    global profile_data

    if profile_data is not None:
        raise HTTPException(
            status_code=409,
            detail="Profile already exists"
        )

    profile_data = profile

    return {
        "status": True,
        "message": "Profile created successfully",
        "data": profile_data.model_dump()
    }


# UPDATE PROFILE
@router.put("/profile")
def update_profile(profile: CareerProfile):

    global profile_data

    if profile_data is None:
        raise HTTPException(
            status_code=404,
            detail="Profile not found"
        )

    profile_data = profile

    return {
        "status": True,
        "message": "Profile updated successfully",
        "data": profile_data.model_dump()
    }


# DELETE PROFILE
@router.delete("/profile")
def delete_profile():

    global profile_data

    if profile_data is None:
        raise HTTPException(
            status_code=404,
            detail="Profile not found"
        )

    profile_data = None

    return {
        " status": True,
        "message": "Profile deleted successfully"
    } 