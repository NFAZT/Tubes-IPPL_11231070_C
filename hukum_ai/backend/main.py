from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List
import json
from pathlib import Path
from datetime import datetime
from typing import Optional

app = FastAPI(title="Legal AI Backend - Lalu Lintas")

# ==== MODEL REQUEST & RESPONSE ====

class QuestionRequest(BaseModel):
    question: str
    username: str  # Menambahkan username untuk melacak riwayat berdasarkan pengguna

class LawSnippet(BaseModel):
    uu: str
    pasal: str
    isi_singkat: str
    keterangan_singkat: str

class AnswerResponse(BaseModel):
    answer: str
    related_laws: List[LawSnippet]

# ==== MODEL RIWAYAT KONSULTASI ====

class ConsultationHistory(BaseModel):
    username: str
    question: str
    answer: str
    timestamp: datetime

# ==== LOAD DATA SAAT STARTUP ====

DATA_PATH = Path(__file__).parent / "data" / "traffic_law_sample.json"
traffic_law_data = []

def load_traffic_law_data():
    global traffic_law_data
    with open(DATA_PATH, "r", encoding="utf-8") as f:
        traffic_law_data = json.load(f)

load_traffic_law_data()

# ==== PENCARIAN SEDERHANA ====

def simple_search(question: str, limit: int = 3):
    """Cari pasal yang relevan berdasarkan kecocokan kata sederhana."""
    q_lower = question.lower()
    scored = []

    for item in traffic_law_data:
        text = " ".join([
            item.get("isi_singkat", ""),
            " ".join(item.get("keyword", [])),
            item.get("keterangan_singkat", "")
        ]).lower()

        score = 0
        for word in q_lower.split():
            if word in text:
                score += 1

        if score > 0:
            scored.append((score, item))

    scored.sort(key=lambda x: x[0], reverse=True)
    result = [s[1] for s in scored[:limit]]
    return result

# ==== MENYIMPAN RIWAYAT KONSULTASI ====

def save_chat_history(username: str, question: str, answer: str):
    # Menyimpan riwayat konsultasi ke dalam file JSON
    chat = {
        "username": username,
        "question": question,
        "answer": answer,
        "timestamp": datetime.now().isoformat()  # Timestamp dalam format ISO
    }
    
    # Tentukan lokasi file untuk menyimpan riwayat
    chat_history_path = Path(__file__).parent / "data" / "chat_history.json"
    with open(chat_history_path, "a", encoding="utf-8") as f:
        json.dump(chat, f, ensure_ascii=False)
        f.write("\n")  # Menambahkan baris baru setelah setiap entri

# ==== ENDPOINT ====

@app.get("/")
def root():
    return {"message": "Legal AI Backend running", "topic": "Lalu Lintas (UU 22/2009)"}

@app.post("/ask-traffic-law", response_model=AnswerResponse)
def ask_traffic_law(req: QuestionRequest):
    # Proses pencarian pasal yang relevan berdasarkan pertanyaan
    related = simple_search(req.question)

    if not related:
        return AnswerResponse(
            answer=(
                "Maaf, aku belum menemukan pasal yang cocok untuk pertanyaan kamu. "
                "Coba gunakan kata kunci lain atau lebih spesifik."
            ),
            related_laws=[]
        )

    # Bangun jawaban untuk pertanyaan yang diberikan
    parts = []
    for item in related:
        parts.append(f"{item['uu']} {item['pasal']}:\n{item['isi_singkat']}")

    answer_text = (
        "Berikut beberapa ketentuan yang terkait dengan pertanyaan kamu "
        "berdasarkan UU Lalu Lintas Indonesia:\n\n"
        + "\n\n".join(parts)
        + "\n\nCatatan: ini hanya ringkasan informasi umum, "
          "bukan nasihat hukum resmi."
    )

    # Model untuk pasal yang relevan
    related_models = [
        LawSnippet(
            uu=item["uu"],
            pasal=item["pasal"],
            isi_singkat=item["isi_singkat"],
            keterangan_singkat=item["keterangan_singkat"],
        )
        for item in related
    ]

    # Simpan riwayat konsultasi setelah jawaban ditemukan
    save_chat_history(req.username, req.question, answer_text)  # Menyimpan riwayat berdasarkan username pengguna

    return AnswerResponse(
        answer=answer_text,
        related_laws=related_models
    )

# ==== ENDPOINT RIWAYAT KONSULTASI ====

@app.get("/chat-history/{username}")
def get_chat_history(username: str):
    # Membaca file chat_history.json
    chat_history_path = Path(__file__).parent / "data" / "chat_history.json"
    chat_history = []

    # Membaca data dari file chat_history.json
    with open(chat_history_path, "r", encoding="utf-8") as f:
        for line in f:
            chat = json.loads(line)
            if chat['username'] == username:
                chat_history.append(chat)

    return {"username": username, "chat_history": chat_history}
