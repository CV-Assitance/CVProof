# CVProof — AI-Assisted CV Builder, Review & Career Platform

Đồ án **SWP391**: Nền tảng web hỗ trợ sinh viên/ứng viên tạo và tối ưu CV bằng AI, đánh giá & góp ý chỉnh sửa chi tiết, đồng bộ dự án từ GitHub, gợi ý việc làm phù hợp, lộ trình phát triển kỹ năng và luyện phỏng vấn cùng AI; đồng thời hỗ trợ nhà tuyển dụng đăng tin và tìm kiếm ứng viên.

---

## Thành viên nhóm

| MSSV | Họ tên | Vai trò |
| --- | --- | --- |
| HE204195 | Nguyễn Anh Dương | Trưởng nhóm, BA, Dev, AI (phụ) |
| HE204227 | Nguyễn Hoàng Hiếu | Dev, AI Engineer (chính) |
| HE210915 | Lê Tuấn Nghĩa | Dev (chính), Thư ký |

---

## Công nghệ sử dụng (Tech Stack)

- **Frontend (`fe/`)**: Vue 3 + Vite
- **Backend (`be/`)**: Java 17 + Spring Boot + REST API
- **AI Service (`ai/`)**: Python + Gemini API
- **Database (`database/`)**: MySQL / MariaDB

---

## Cấu trúc thư mục

```text
CVProof/
├── fe/                     # Vue 3 + Vite
├── be/                     # Java 17 + Spring Boot (REST API)
├── ai/                     # Python AI service (Gemini API, prompts, benchmarks)
├── database/               # SQL schema chính thức (cvproof.sql) và seed data
├── docs/
│   ├── DRIVE_LINKS.md      # Mục lục liên kết tài liệu Google Drive
│   ├── database/           # Ảnh ERD export / ghi chú DB
│   └── api/                # Tài liệu API / Postman collection
├── AGENTS.md               # Ngữ cảnh dự án và Drive IDs cho AI Agent
├── docker-compose.yml      # Khởi chạy nhanh DB MariaDB/MySQL đồng nhất
├── .env.example            # Mẫu biến môi trường (copy thành .env)
└── .gitignore
```

---

## Tài liệu dự án (Google Drive)

Tài liệu đồ án SWP391 và sơ đồ gốc được quản lý tập trung trên Google Drive (xem chi tiết từng file tại [docs/DRIVE_LINKS.md](docs/DRIVE_LINKS.md)):

- **Thư mục tài liệu chung (`Bo_mau_tai_lieu_do_an`)**: https://drive.google.com/drive/folders/1MKDa4n4dJsdqDW1BUDX5JVI-U_Lb71vc
- **Sơ đồ ERD (`CVProof.drawio`)**: https://drive.google.com/file/d/1y8Sjr_dY70Lk1NssPopZ11JgEIXWRGRz/view?usp=drivesdk

---

## Hướng dẫn setup nhanh (Local)

### 1. Cấu hình biến môi trường
```bash
cp .env.example .env
# Mở file .env và điền mật khẩu DB, GEMINI_API_KEY, GitHub OAuth...
```

### 2. Khởi tạo Database
- **Cách 1 (Docker — khuyến nghị):**
  ```bash
  docker compose up -d
  ```
  Database `cvproof` sẽ tự động được tạo và import từ `database/cvproof.sql`.
- **Cách 2 (XAMPP / MySQL local):**
  Tạo database tên `cvproof` (collation `utf8mb4_general_ci`) và import file `database/cvproof.sql`.

### 3. Khởi chạy các service
*(Sẽ bổ sung lệnh cụ thể sau khi khởi tạo project trong `be/`, `fe/`, `ai/`)*
- `be/`: Spring Boot (`http://localhost:8080`)
- `ai/`: Python AI Service (`http://localhost:8000`)
- `fe/`: Vue 3 + Vite (`http://localhost:5173`)

---

## Quy ước Git cơ bản

- Không push trực tiếp vào `main`; tạo nhánh theo tính năng/nhiệm vụ: `feat/<ten-chuc-nang>`, `fix/<ten-loi>`, `docs/<noi-dung>`.
- Không commit file `.env`, API key hoặc file build (`node_modules/`, `target/`, `.venv/`).
- Luôn cập nhật `database/cvproof.sql` khi có thay đổi schema DB đã chốt trên `CVProof.drawio`.
