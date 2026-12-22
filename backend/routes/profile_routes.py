from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from database.connection import get_db

from models.career_profile import CareerProfile

from services.profile_service import ProfileService


router = APIRouter(tags=["Career Profile"])


def get_profile_service(
    db: Session = Depends(get_db)
):
    return ProfileService(db)


@router.get(
    "/profile",
    response_model=CareerProfile
)
def get_profile(
    service: ProfileService = Depends(
        get_profile_service
    )
):
    return service.get_profile()


@router.post("/profile", status_code=201)
def create_profile(
    profile: CareerProfile,
    service: ProfileService = Depends(
        get_profile_service
    )
):
    return service.create_profile(profile)


@router.put("/profile")
def update_profile(
    profile: CareerProfile,
    service: ProfileService = Depends(
        get_profile_service
    )
):
    return service.update_profile(profile)


@router.delete("/profile")
def delete_profile(
    service: ProfileService = Depends(
        get_profile_service
    )
):
    return service.delete_profile()