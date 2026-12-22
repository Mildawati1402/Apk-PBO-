from db import get_connection

DATA_BUKU = {
    "Petualangan Bintang Kecil": {
        "moral": "Setiap hal kecil memiliki peran dan cahayanya masing-masing.",
        "content": (
            "Halaman 1: Di langit malam, ada bintang kecil yang merasa cahayanya paling redup dibanding bintang lain.\n"
            "---HALAMAN---\n"
            "Halaman 2: Ia turun mencari tahu cara agar bisa bersinar lebih terang, lalu bertemu kunang-kunang di tepi hutan.\n"
            "---HALAMAN---\n"
            "Halaman 3: Kunang-kunang menjelaskan bahwa setiap cahaya punya peran, termasuk menuntun anak kecil yang takut gelap.\n"
            "---HALAMAN---\n"
            "Halaman 4: Bintang kecil kembali ke langit dengan bangga karena ia tahu dirinya tetap berharga."
        ),
    },
    "Semut dan Belalang": {
        "moral": "Rajinlah bekerja dan menabung untuk masa depan, jangan hanya bermain.",
        "content": (
            "Halaman 1: Di sebuah taman penuh bunga, semut bernama Pipi sibuk mengangkut butiran gandum ke sarangnya. Sementara itu, belalang bernama Lala asyik bernyanyi dan melompat-lompat.\n"
            "---HALAMAN---\n"
            "Halaman 2: Lala mengejek Pipi yang tidak mau ikut bermain. Pipi hanya tersenyum dan menjawab bahwa ia menyiapkan makanan sebelum musim dingin datang.\n"
            "---HALAMAN---\n"
            "Halaman 3: Musim dingin tiba, hujan deras turun, dan makanan menjadi langka. Lala kelaparan serta kedinginan di luar sarang.\n"
            "---HALAMAN---\n"
            "Halaman 4: Pipi tetap berbagi sedikit makanan. Sejak hari itu, Lala belajar rajin bekerja dan menabung untuk masa depan."
        ),
    },
    "Bawang Merah dan Bawang Putih": {
        "moral": "Kebaikan hati, kesabaran, dan kejujuran akan selalu mendapatkan balasan yang indah.",
        "content": (
            "Halaman 1: Bawang Putih tinggal bersama ibu tiri dan saudaranya, Bawang Merah. Ia selalu mengerjakan semua tugas rumah dengan sabar.\n"
            "---HALAMAN---\n"
            "Halaman 2: Suatu hari, selendang kesayangan ibu tiri hanyut di sungai. Bawang Putih menyusuri sungai hingga bertemu nenek tua yang meminta ia membantu pekerjaan rumah.\n"
            "---HALAMAN---\n"
            "Halaman 3: Karena jujur dan rajin, Bawang Putih diberi hadiah labu. Saat dibelah di rumah, isinya ternyata emas dan permata.\n"
            "---HALAMAN---\n"
            "Halaman 4: Bawang Merah dan ibunya meniru cara itu tapi bersikap serakah. Labu yang mereka bawa pulang justru berisi hewan berbisa."
        ),
    },
    "Kelinci dan Kura-Kura": {
        "moral": "Jangan pernah sombong; ketekunan dan usaha yang konsisten akan mengalahkan keangkuhan.",
        "content": (
            "Halaman 1: Kelinci yang sombong menantang Kura-Kura berlomba lari melintasi hutan. Semua hewan berkumpul menonton.\n"
            "---HALAMAN---\n"
            "Halaman 2: Begitu lomba dimulai, Kelinci melesat jauh ke depan. Merasa pasti menang, ia memutuskan tidur siang di bawah pohon.\n"
            "---HALAMAN---\n"
            "Halaman 3: Kura-Kura tidak berhenti sedetik pun. Langkahnya memang pelan, tetapi konsisten melewati bayangan pohon tempat Kelinci tertidur.\n"
            "---HALAMAN---\n"
            "Halaman 4: Kelinci terbangun saat garis finis sudah dekat, namun Kura-Kura tiba lebih dulu dan memenangkan perlombaan."
        ),
    },
    "Si Kancil dan Buaya": {
        "moral": "Kecerdikan dapat membantu mengatasi masalah, gunakanlah selalu untuk kebaikan.",
        "content": (
            "Halaman 1: Si Kancil ingin menyeberangi sungai deras untuk memakan buah-buahan segar di seberang, tetapi banyak buaya mengintai.\n"
            "---HALAMAN---\n"
            "Halaman 2: Kancil mendapat ide dan memanggil Raja Buaya. Ia mengaku membawa undangan pesta dari raja hutan untuk menghitung jumlah buaya.\n"
            "---HALAMAN---\n"
            "Halaman 3: Para buaya berbaris rapi membentuk jembatan dari tepi ke tepi. Kancil melompati punggung mereka sambil berhitung dengan lincah.\n"
            "---HALAMAN---\n"
            "Halaman 4: Begitu sampai di seberang, Kancil berterima kasih dan berpamitan. Sejak itu ia selalu memakai akalnya dengan hati-hati."
        ),
    },
    "Malin Kundang": {
        "moral": "Hormati dan sayangi orang tua yang telah membesarkan kita, jangan pernah melupakan jasa mereka.",
        "content": (
            "Halaman 1: Di sebuah desa nelayan di pantai Sumatra Barat, Malin Kundang hidup bersama ibunya yang bekerja keras seorang diri.\n"
            "---HALAMAN---\n"
            "Halaman 2: Suatu hari, Malin merantau menumpang kapal dagang. Bertahun-tahun kemudian, ia pulang sebagai saudagar kaya dengan kapal besar dan istri yang cantik.\n"
            "---HALAMAN---\n"
            "Halaman 3: Ibunya datang menyambut dengan penuh haru, namun Malin malu mengakui wanita tua berpakaian lusuh itu sebagai ibunya dan mengusirnya.\n"
            "---HALAMAN---\n"
            "Halaman 4: Hati sang ibu hancur dan berdoa. Badai datang menerjang, lalu kapal dan tubuh Malin perlahan berubah menjadi batu di tepi pantai."
        ),
    },
}

CERITA_PENGGANTI = {
    "title": "Timun Mas",
    "author": "Cerita Rakyat",
    "illustrator": "Rina Kartika",
    "age_group": "7-9 Tahun",
    "language": "Indonesia",
    "rating": 4,
    "status": "Belum Dibacakan",
    "moral_value": "Keberanian dan akal cerdik membantu kita menghadapi kesulitan.",
    "content": (
        "Halaman 1: Seorang janda tua bernama Mbok Srini mendapat biji mentimun ajaib dari raksasa. Dari dalamnya lahir gadis kecil bernama Timun Mas.\n"
        "---HALAMAN---\n"
        "Halaman 2: Saat Timun Mas beranjak dewasa, raksasa datang menagih janji. Sebelum melarikan diri, Mbok Srini menemui pertapa dan diberi empat kantong ajaib.\n"
        "---HALAMAN---\n"
        "Halaman 3: Di tengah pelarian, Timun Mas menaburkan biji mentimun, jarum, garam, dan terasi yang berubah menjadi rintangan sehingga raksasa tertahan.\n"
        "---HALAMAN---\n"
        "Halaman 4: Raksasa akhirnya tenggelam di lautan lumpur. Timun Mas pun pulang dan hidup damai bersama ibunya."
    ),
}

conn = get_connection()
if not conn:
    print("Gagal konek ke MySQL.")
    raise SystemExit(1)

cursor = conn.cursor(dictionary=True)

# 1. Cari baris "Si Kancil dan Buaya" yang kosong/tanpa ilustrator untuk diganti
cursor.execute(
    """
    SELECT id, illustrator
    FROM books
    WHERE title = %s
    ORDER BY (illustrator IS NOT NULL AND illustrator != '') DESC, id ASC
    """,
    ("Si Kancil dan Buaya",),
)
kancil_rows = cursor.fetchall()

if len(kancil_rows) > 1:
    target_id = kancil_rows[-1]["id"]
    cursor.execute("SELECT id FROM categories ORDER BY id ASC LIMIT 1")
    cat = cursor.fetchone()
    category_id = cat["id"] if cat else None

    cursor.execute(
        """
        UPDATE books
        SET title = %s,
            author = %s,
            illustrator = %s,
            category_id = %s,
            age_group = %s,
            language = %s,
            moral_value = %s,
            rating = %s,
            status = %s,
            content = %s
        WHERE id = %s
        """,
        (
            CERITA_PENGGANTI["title"],
            CERITA_PENGGANTI["author"],
            CERITA_PENGGANTI["illustrator"],
            category_id,
            CERITA_PENGGANTI["age_group"],
            CERITA_PENGGANTI["language"],
            CERITA_PENGGANTI["moral_value"],
            CERITA_PENGGANTI["rating"],
            CERITA_PENGGANTI["status"],
            CERITA_PENGGANTI["content"],
            target_id,
        ),
    )
    print(f"Mengganti Si Kancil dan Buaya (id={target_id}) menjadi {CERITA_PENGGANTI['title']}.")

# 2. Update content & moral_value untuk judul yang tersisa
updated = 0
for title, info in DATA_BUKU.items():
    cursor.execute(
        """
        UPDATE books
        SET content = %s,
            moral_value = COALESCE(NULLIF(TRIM(moral_value), ''), %s)
        WHERE title = %s
        """,
        (info["content"], info["moral"], title),
    )
    updated += cursor.rowcount

conn.commit()

cursor.execute("SELECT id, title, illustrator, moral_value FROM books ORDER BY id DESC")
rows = cursor.fetchall()
cursor.close()
conn.close()

print(f"Selesai. Baris terupdate: {updated}")
for r in rows:
    print(f"- [{r['id']}] {r['title']} (Ilus: {r['illustrator']}) | Moral: {r['moral_value']}")