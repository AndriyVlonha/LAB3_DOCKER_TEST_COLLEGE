from flask import Flask, render_template
import redis as redis_lib
import os

app = Flask(__name__)

def get_redis():
    return redis_lib.Redis(
        host=os.getenv("REDIS_HOST", "redis"),
        port=int(os.getenv("REDIS_PORT", 6379)),
        decode_responses=True,
    )


@app.route("/")
def index():
    return render_template("index.html")


@app.route("/api/info")
def api_info():
    data = {
        "app":     "Lab3 Docker Compose",
        "version": "1.0.0",
        "author":  os.getenv("AUTHOR", "Andriy Vlonha 42-CS CHNU"),
        "services": ["Flask 3.0", "Nginx alpine", "Redis 7"],
        "network": "lab3_network",
        "port":    8080,
    }
    return render_template("info.html", data=data)


@app.route("/api/counter")
def api_counter():
    count = None
    error = None
    try:
        r = get_redis()
        count = r.incr("visit_count")
    except Exception as e:
        error = str(e)

    return render_template("counter.html", count=count, error=error)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)