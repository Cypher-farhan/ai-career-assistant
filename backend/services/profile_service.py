from fastapi import HTTPException
from sqlalchemy.orm import Session
from sqlalchemy.exc import IntegrityError

from models.career_profile import CareerProfile
from models.profile_db import ProfileDB


class ProfileService:

    def __init__(self, db: Session):
        self.db = db

    def _find_profile(self):

        return self.db.get(ProfileDB, 1)

    # GET PROFILE

    def get_profile(self):

        profile = self._find_profile()

        if profile is None:
            raise HTTPException(
                status_code=404,
                detail="Profile not found"
            )

        return profile

    # CREATE PROFILE

    def create_profile(self, profile: CareerProfile):

        existing_profile = self._find_profile()

        if existing_profile is not None:
            raise HTTPException(
                status_code=409,
                detail="Profile already exists"
            )

        new_profile = ProfileDB(
            id=1,
            **profile.model_dump()
        )

        self.db.add(new_profile)

        try:
            self.db.commit()
        except IntegrityError:
            self.db.rollback()
            raise HTTPException(
                status_code=409,
                detail="Profile already exists"
            )

        self.db.refresh(new_profile)

        return {
            "status": True,
            "message": "Profile created successfully",
            "data": CareerProfile.model_validate(
                new_profile
            ).model_dump()
        }

    # UPDATE PROFILE

    def update_profile(self, profile: CareerProfile):

        existing_profile = self.get_profile()

        for key, value in profile.model_dump().items():

            setattr(existing_profile, key, value)

        self.db.commit()

        self.db.refresh(existing_profile)

        return {
            "status": True,
            "message": "Profile updated successfully",
            "data": CareerProfile.model_validate(
                existing_profile
            ).model_dump()
        }

    # DELETE PROFILE

    def delete_profile(self):

        profile = self.get_profile()

        self.db.delete(profile)

        self.db.commit()

        return {
            "status": True,
            "message": "Profile deleted successfully"
        }