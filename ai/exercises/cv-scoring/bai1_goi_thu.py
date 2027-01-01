# Bài 1: gọi thử Gemini. File này chạy được luôn, chỉ cần có khóa trong file .env
from dotenv import load_dotenv
from google import genai

load_dotenv()             # đọc GEMINI_API_KEY từ file .env
client = genai.Client()   # tự lấy khóa vừa đọc

ket_qua = client.interactions.create(
    model="gemini-3.8-flash",
    input="Giải thích CV là gì trong 2 câu, dễ hiểu.",
)
print(ket_qua.output_text)
