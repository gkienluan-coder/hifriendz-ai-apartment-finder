import os

from dotenv import load_dotenv
from flask import Flask, jsonify
from werkzeug.exceptions import HTTPException

load_dotenv()

app = Flask(__name__)


@app.get("/health")
def health():
    return jsonify(
        status="ok",
        service="ai-service",
    ), 200


@app.errorhandler(Exception)
def handle_unexpected_error(error):
    if isinstance(error, HTTPException):
        return error
    app.logger.exception("Unhandled request error: %s", error)
    return jsonify(error="Internal server error"), 500


if __name__ == "__main__":
    port = int(os.environ.get("PORT", "5001"))
    if not 1 <= port <= 65535:
        raise ValueError("PORT must be an integer between 1 and 65535")
    app.run(host="0.0.0.0", port=port)
