from app import app

def test_home_route():
    # Use Flask test client to check if home page loads
    client = app.test_client()
    response = client.get("/")
    assert response.status_code == 200
    assert b"MovieGenie" in response.data  # basic content check
