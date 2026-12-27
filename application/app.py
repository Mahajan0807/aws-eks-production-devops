
from flask import Flask, jsonify
import os

app = Flask(__name__)

APP_NAME = os.getenv("APP_NAME", "aws-eks-production-devops")
APP_ENV = os.getenv("APP_ENV", "dev")


@app.route("/", methods=["GET"])
def home():
    return jsonify({
        "application": APP_NAME,
        "environment": APP_ENV,
        "message": "Application is running successfully!"
    }), 200


@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "healthy"}), 200


@app.route("/ready", methods=["GET"])
def readiness():
    return jsonify({"status": "ready"}), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

