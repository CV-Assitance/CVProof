# Bài tập: AI chấm CV

**Mục tiêu:** tự viết được chương trình nhận một CV và vị trí ứng tuyển, rồi trả về điểm và nhận xét. Đây là phần lõi của chức năng AI Scoring.

**Hạn nộp:** 3/1/2027. **Thời gian làm:** chia 2 buổi, làm lần lượt từ bài 1.

## Phần A. Tự tìm hiểu

Mỗi câu viết 2–3 dòng theo ý hiểu của mình. Được hỏi AI, nhưng khi kiểm tra phải tự giải thích được.

1.  API là gì? Chương trình của mình gọi Gemini diễn ra thế nào?
2.  Khóa API là gì? Vì sao phải để trong file `.env`, không đưa lên Git?
3.  Prompt là gì? Prompt tốt để chấm CV cần có những gì?
4.  JSON là gì? Vì sao cần AI trả JSON thay vì một đoạn văn?
5.  Vì sao chấm cùng một CV nhiều lần mà điểm có thể khác nhau?

Tài liệu đọc: https://aistudio.google.com/docs/get-started và https://aistudio.google.com/docs/structured-output

## Phần B. Bài tập

### Chuẩn bị

Lấy khóa miễn phí tại https://aistudio.google.com/apikey. Đổi tên file `env_mau.txt` thành `.env` rồi dán khóa vào. Mở terminal trong thư mục bài tập và chạy:

```bash
pip install -r requirements.txt
```

### Bài 1. Gọi được Gemini

Chạy `python bai1_goi_thu.py`. Sau đó sửa câu hỏi trong file và chạy lại. **Đạt khi:** Gemini trả lời đúng câu hỏi bạn sửa.

### Bài 2. Chấm một CV

Mở `bai2_cham_cv.py`, làm 6 chỗ ghi TODO. AI chấm 4 tiêu chí, mỗi tiêu chí từ 0 đến 100:

| **Tên trong code** | **Chấm cái gì**                              |
|--------------------|----------------------------------------------|
| `content_score`      | Nội dung có cụ thể, có kết quả không         |
| `skills_score`       | Kỹ năng, dự án có hợp vị trí ứng tuyển không |
| `formatting_score`   | Các mục có đủ và sắp xếp hợp lý không        |
| `clarity_score`      | Câu chữ có rõ ràng, dễ hiểu không            |

**Đạt khi:** có file `ket_qua.json` gồm 4 điểm, điểm tổng, điểm mạnh, điểm yếu và gợi ý sửa.

### Bài 3. Chấm 3 lần và so sánh

Chấm `cv_mau.txt` 3 lần, ghi điểm vào bảng. Nếu điểm tổng lệch quá 10, sửa prompt cho rõ hơn rồi chấm lại. **Đạt khi:** có bảng điểm và 2–3 dòng nhận xét.

### Bài 4. Xử lý lỗi

Thử 2 trường hợp: CV rỗng và khóa API sai. **Đạt khi:** chương trình báo lỗi bằng tiếng Việt dễ hiểu, không hiện một loạt chữ đỏ.

### Làm thêm nếu còn thời gian

Đọc chữ từ file PDF bằng thư viện `pypdf` (đã cài ở bước chuẩn bị), rồi chấm CV đó.

## Phần C. Cách nộp

- Một file zip gồm: code, `ket_qua.json`, và một file Word có câu trả lời phần A, bảng điểm bài 3, ảnh chụp bài 4.
- **Xóa file `.env` khỏi zip trước khi gửi.**
- Chỉ dùng CV giả, không dùng CV thật của ai.
- Kẹt quá 30 phút thì nhắn trưởng nhóm: đang làm bài nào, lỗi gì, đã thử gì.

Khi kiểm tra, bạn sẽ chạy chương trình trực tiếp, giải thích code và sửa một chỗ nhỏ theo yêu cầu.
