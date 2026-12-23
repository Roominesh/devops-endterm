import os
import platform
import socket
from flask import Flask, jsonify, render_template


def create_app():
    app = Flask(__name__)
    app.config.update(
        APP_NAME=os.getenv("APP_NAME", "DevOps 1 End-Term App"),
        APP_ENV=os.getenv("APP_ENV", "development"),
        APP_VERSION=os.getenv("APP_VERSION", "1.0"),
        APP_MESSAGE=os.getenv("APP_MESSAGE", "Deployed successfully"),
    )

    @app.get("/")
    def index():
        return render_template(
            "index.html",
            app_name=app.config["APP_NAME"],
            app_message=app.config["APP_MESSAGE"],
        )

    @app.get("/health")
    def health():
        return jsonify(status="healthy", service="devops-endterm"), 200

    @app.get("/info")
    def info():
        return jsonify(
            app_name=app.config["APP_NAME"],
            environment=app.config["APP_ENV"],
            version=app.config["APP_VERSION"],
            hostname=socket.gethostname(),
            platform=platform.platform(),
            python_version=platform.python_version(),
        )

    return app


app = create_app()

