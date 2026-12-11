from fastapi import FastAPI
from routes.profile_routes import router

app = FastAPI(
    title="AI Career Assistant",
    version="1.0.0"
)

app.include_router(router)


@app.get("/")
def home():
    return {
        "status": True,
        "message": "Welcome to AI Career Assistant"
    }