from flask import Flask , render_template
import os , markdown 

app = Flask(__name__)

@app.route("/")
def index():
    posts = os.listdir("posts")
    return render_template("index.html", posts=posts)

@app.route("/post/<name>")
def post(name):
    with open(f"posts/{name}", "r") as f:
        content = markdown.markdown(f.read())
    return content 


if __name__ == "__main__":
    app.run(debug=True)


