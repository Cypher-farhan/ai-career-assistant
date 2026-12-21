from fastapi import HTTPException
from models.career_profile import CareerProfile


class ProfileService:

    def __init__(self):

        self._profile = CareerProfile(
            name="Demo User",
            profession="Flutter Developer",
            experience=2,
            skills=["Flutter", "Dart"],
            target_role="AI Developer",
            learning_goal="Generative AI"
        )

    def get_profile(self):

        if self._profile is None:
            raise HTTPException(
                status_code=404,
                detail="Profile not found"
            )

        return self._profile

    def create_profile(self, profile: CareerProfile):

        if self._profile is not None:
            raise HTTPException(
                status_code=409,
                detail="Profile already exists"
            )

        self._profile = profile

        return {
            "status": True,
            "message": "Profile created successfully",
            "data": self._profile.model_dump()
        }

    def update_profile(self, profile: CareerProfile):

        if self._profile is None:
            raise HTTPException(
                status_code=404,
                detail="Profile not found"
            )

        self._profile = profile

        return {
            "status": True,
            "message": "Profile updated successfully",
            "data": self._profile.model_dump()
        }

    def delete_profile(self):

        if self._profile is None:
            raise HTTPException(
                status_code=404,
                detail="Profile not found"
            )

        self._profile = None

        return {
            "status": True,
            "message": "Profile deleted successfully"
        }


profile_service = ProfileService()