from app.app import app


def test_health_endpoint():
    client = app.test_client()
    response = client.get("/health")
    assert response.status_code == 200
    assert response.get_json()["status"] == "healthy"


def test_home_endpoint():
    client = app.test_client()
    assert client.get("/").status_code == 200


def test_info_endpoint():
    client = app.test_client()
    assert client.get("/info").status_code == 200


def test_unknown_endpoint_returns_not_found():
    client = app.test_client()
    assert client.get("/not-found").status_code == 404
