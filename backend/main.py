from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def home():
    return {
        "status": True,
        "message": "Welcome to AI Career Assistant"
    }

@app.get("/profile")
def profile():
    name = "Demo User"
    profession = "Flutter Developer"
    experience = 2

    return {
        "name": name,
        "profession": profession,
        "experience": experience
    }