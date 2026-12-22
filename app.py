from flask import Flask, render_template, request, redirect, url_for, make_response
from db import get_connection

app = Flask(__name__)

USERS = {
    "owner": {"password": "owner123", "role": "owner"},
    "pembaca": {"password": "baca123", "role": "reader"},
}


def get_current_role():
    role = request.args.get("role") or request.cookies.get("role") or "reader"
    return "owner" if role == "owner" else "reader"


def is_authenticated():
    auth = request.cookies.get("auth_user")
    return auth in USERS


@app.route("/login", methods=["GET", "POST"])
def login():
    error = None
    if request.method == "POST":
        username = request.form.get("username", "").strip()
        password = request.form.get("password", "").strip()
        user = USERS.get(username)
        if user and user["password"] == password:
            resp = make_response(redirect(url_for("index")))
            resp.set_cookie("auth_user", username, max_age=60 * 60 * 24 * 7)
            resp.set_cookie("role", user["role"], max_age=60 * 60 * 24 * 7)
            return resp
        error = "Username atau password salah."

    return render_template("login.html", error=error)


@app.route("/logout")
def logout():
    resp = make_response(redirect(url_for("login")))
    resp.delete_cookie("auth_user")
    resp.delete_cookie("role")
    return resp


@app.route("/owner")
def owner_mode():
    if not is_authenticated():
        return redirect(url_for("login"))
    resp = make_response(redirect(url_for("index")))
    resp.set_cookie("role", "owner", max_age=60 * 60 * 24 * 7)
    return resp


@app.route("/reader")
def reader_mode():
    if not is_authenticated():
        return redirect(url_for("login"))
    resp = make_response(redirect(url_for("index")))
    resp.set_cookie("role", "reader", max_age=60 * 60 * 24 * 7)
    return resp


@app.route("/")
def index():
    if not is_authenticated():
        return redirect(url_for("login"))

    search = request.args.get("search", "").strip()
    age_group = request.args.get("age_group", "").strip()

    conn = get_connection()
    if not conn:
        return "<h3>Gagal terhubung ke database MySQL. Pastikan MySQL sudah berjalan.</h3>"

    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT id, name FROM categories ORDER BY name ASC")
    categories = cursor.fetchall()

    query = """
        SELECT b.*, c.name AS category_name
        FROM books b
        LEFT JOIN categories c ON b.category_id = c.id
        WHERE 1=1
    """
    params = []

    if search:
        query += " AND (b.title LIKE %s OR b.author LIKE %s OR b.moral_value LIKE %s)"
        like_val = f"%{search}%"
        params.extend([like_val, like_val, like_val])

    if age_group and age_group != "Semua Kelompok Usia":
        query += " AND b.age_group = %s"
        params.append(age_group)

    query += " ORDER BY b.id DESC"
    cursor.execute(query, params)
    books = cursor.fetchall()

    cursor.close()
    conn.close()

    role = get_current_role()
    resp = make_response(
        render_template(
            "index.html",
            books=books,
            categories=categories,
            search=search,
            selected_age=age_group,
            role=role,
        )
    )
    if request.args.get("role") in ("owner", "reader"):
        resp.set_cookie("role", role, max_age=60 * 60 * 24 * 7)
    return resp


@app.route("/add", methods=["POST"])
def add_book():
    if not is_authenticated() or get_current_role() != "owner":
        return redirect(url_for("index"))

    title = request.form.get("title", "").strip()
    author = request.form.get("author", "").strip()
    illustrator = request.form.get("illustrator", "").strip() or None
    category_id = request.form.get("category_id") or None
    age_group = request.form.get("age_group", "4-6 Tahun").strip()
    language = request.form.get("language", "Indonesia").strip()
    status = request.form.get("status", "Belum Dibacakan").strip()
    rating = request.form.get("rating", 0)
    moral_value = request.form.get("moral_value", "").strip() or None
    content = request.form.get("content", "").strip() or None

    if not title or not author:
        return redirect(url_for("index"))

    try:
        rating_val = max(0, min(5, int(rating)))
    except ValueError:
        rating_val = 0

    conn = get_connection()
    if conn:
        cursor = conn.cursor()
        cursor.execute(
            """
            INSERT INTO books (
                title, author, illustrator, category_id,
                age_group, language, moral_value, rating, status, content
            )
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """,
            (
                title,
                author,
                illustrator,
                category_id,
                age_group,
                language,
                moral_value,
                rating_val,
                status,
                content,
            ),
        )
        conn.commit()
        cursor.close()
        conn.close()

    return redirect(url_for("index"))


@app.route("/update/<int:book_id>", methods=["POST"])
def update_status(book_id):
    if not is_authenticated():
        return redirect(url_for("login"))

    status = request.form.get("status", "").strip()
    if status:
        conn = get_connection()
        if conn:
            cursor = conn.cursor()
            cursor.execute(
                "UPDATE books SET status = %s WHERE id = %s",
                (status, book_id),
            )
            conn.commit()
            cursor.close()
            conn.close()
    return redirect(url_for("index"))


@app.route("/delete/<int:book_id>", methods=["POST"])
def delete_book(book_id):
    if not is_authenticated() or get_current_role() != "owner":
        return redirect(url_for("index"))

    conn = get_connection()
    if conn:
        cursor = conn.cursor()
        cursor.execute("DELETE FROM books WHERE id = %s", (book_id,))
        conn.commit()
        cursor.close()
        conn.close()
    return redirect(url_for("index"))


@app.route("/read/<int:book_id>")
def read_book(book_id):
    if not is_authenticated():
        return redirect(url_for("login"))

    conn = get_connection()
    if not conn:
        return "<h3>Gagal terhubung ke database MySQL.</h3>"

    cursor = conn.cursor(dictionary=True)
    cursor.execute(
        """
        SELECT b.*, c.name AS category_name
        FROM books b
        LEFT JOIN categories c ON b.category_id = c.id
        WHERE b.id = %s
        """,
        (book_id,),
    )
    book = cursor.fetchone()
    cursor.close()
    conn.close()

    if not book:
        return "<h3>Buku tidak ditemukan.</h3>", 404

    raw_content = book.get("content") or "Isi cerita belum ditambahkan untuk buku ini."
    pages = [p.strip() for p in raw_content.split("---HALAMAN---") if p.strip()]
    if not pages:
        pages = [raw_content]

    total_pages = len(pages)
    page = request.args.get("page", 1, type=int) or 1
    page = max(1, min(page, total_pages))
    current_text = pages[page - 1]

    return render_template(
        "read.html",
        book=book,
        page=page,
        total_pages=total_pages,
        current_text=current_text,
    )


if __name__ == "__main__":
    app.run(debug=True)