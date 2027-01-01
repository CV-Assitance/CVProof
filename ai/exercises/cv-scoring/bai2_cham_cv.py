# Bài 2: chấm CV bằng AI, kết quả trả về dạng JSON
# Làm lần lượt các chỗ ghi TODO. Chạy: python bai2_cham_cv.py
import json
from pathlib import Path

from dotenv import load_dotenv
from google import genai
from pydantic import BaseModel, Field

load_dotenv()
MODEL = "gemini-3.8-flash"


class KetQua(BaseModel):
    """Khuôn JSON mà AI phải trả về."""
    content_score: int = Field(ge=0, le=100)   # ge=0, le=100: chỉ nhận điểm từ 0 đến 100
    # TODO 1: thêm skills_score, formatting_score, clarity_score giống dòng trên
    strengths: list[str]      # điểm mạnh
    # TODO 2: thêm weaknesses (điểm yếu) và suggestions (gợi ý sửa)


# TODO 3: viết lời dặn cho AI: AI đóng vai gì, chấm 4 tiêu chí nào,
#         bao nhiêu điểm là tốt hay kém, không được bịa thông tin không có trong CV
LOI_DAN = """..."""


def cham_cv(noi_dung_cv: str, vi_tri: str) -> dict:
    # TODO 4: nếu CV rỗng thì báo lỗi luôn, không gọi AI

    client = genai.Client()
    tra_loi = client.interactions.create(
        model=MODEL,
        system_instruction=LOI_DAN,
        input=f"Vị trí ứng tuyển: {vi_tri}\n\nNội dung CV:\n{noi_dung_cv}",
        response_format={
            "type": "text",
            "mime_type": "application/json",
            "schema": KetQua.model_json_schema(),
        },
    )
    diem = KetQua.model_validate_json(tra_loi.output_text).model_dump()

    # TODO 5: tính overall_score = trung bình cộng 4 điểm, làm tròn, rồi thêm vào diem
    return diem


if __name__ == "__main__":
    cv = Path("cv_mau.txt").read_text(encoding="utf-8")
    ket_qua = cham_cv(cv, "Java Backend Intern")
    print(json.dumps(ket_qua, ensure_ascii=False, indent=2))
    # TODO 6: lưu kết quả ra file ket_qua.json
