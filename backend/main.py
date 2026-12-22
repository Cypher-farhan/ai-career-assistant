from fastapi import FastAPI

from database.connection import Base, engine

from models.profile_db import ProfileDB

from routes.profile_routes import router


Base.metadata.create_all(bind=engine)


app = FastAPI(
    title="AI Career Assistant",
    description="Flutter and Python AI Career Platform",
    version="1.0.0"
)


app.include_router(router)


@app.get("/")
def home():

    return {
        "status": True,
        "message": "Welcome to AI Career Assistant"
    }