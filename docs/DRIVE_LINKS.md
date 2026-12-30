# Liên kết Tài liệu Google Drive — CVProof (SWP391)

> **Nguyên tắc quản lý tài liệu (Single Source of Truth):**
> - Toàn bộ tài liệu nộp đồ án SWP391 (`.docx`, `.xlsx`), biên bản họp và sơ đồ gốc `.drawio` được lưu trữ và chỉnh sửa chính thức trên **Google Drive** để tránh xung đột Git và phình dung lượng repo.
> - Repo Git chỉ lưu mã nguồn (`fe/`, `be/`, `ai/`), SQL schema (`database/`), và tài liệu kỹ thuật dạng Markdown/ảnh export (`docs/`).

---

## 1. Tài nguyên chính

| Tên | Loại | Drive ID | Liên kết | Ghi chú |
| --- | --- | --- | --- | --- |
| **Bo_mau_tai_lieu_do_an** | Folder | `1MKDa4n4dJsdqDW1BUDX5JVI-U_Lb71vc` | [Mở trên Google Drive](https://drive.google.com/drive/folders/1MKDa4n4dJsdqDW1BUDX5JVI-U_Lb71vc) | Thư mục tài liệu đồ án SWP391 chung của nhóm |
| **CVProof.drawio** | Draw.io (ERD) | `1y8Sjr_dY70Lk1NssPopZ11JgEIXWRGRz` | [Mở trên Google Drive](https://drive.google.com/file/d/1y8Sjr_dY70Lk1NssPopZ11JgEIXWRGRz/view?usp=drivesdk) | Sơ đồ ERD cơ sở dữ liệu (đối chiếu với `database/cvproof.sql`) |

---

## 2. Mục lục bên trong `Bo_mau_tai_lieu_do_an`

| Tài liệu / Thư mục | Drive ID | Liên kết | Mục đích |
| --- | --- | --- | --- |
| `0_AI_Usage_Report.xlsx` | `1mqF7hKsJrhncVA5UcK1KVm3tHl6-8zMb` | [Mở file](https://drive.google.com/file/d/1mqF7hKsJrhncVA5UcK1KVm3tHl6-8zMb/view) | Báo cáo sử dụng công cụ AI trong đồ án |
| `1_Project_Tracking.xlsx` | `11JiX1EK8WBgUc5kNzhGVfzXs7fALmEjg` | [Mở file](https://drive.google.com/file/d/11JiX1EK8WBgUc5kNzhGVfzXs7fALmEjg/view) | Danh sách 26 chức năng/màn hình, phân công và tiến độ từng Iteration |
| `2_RDS_Document.docx` | `11-KTceBilTS-9sQhLmTpkl6vQv-lfB_l` | [Mở file](https://drive.google.com/file/d/11-KTceBilTS-9sQhLmTpkl6vQv-lfB_l/view) | Tài liệu đặc tả yêu cầu (Requirement Definition Specification) |
| `3_SDS_Document.docx` | `1bS2gBjfRddrW0QLfAcnKoJpq14whAD52` | [Mở file](https://drive.google.com/file/d/1bS2gBjfRddrW0QLfAcnKoJpq14whAD52/view) | Tài liệu thiết kế hệ thống (Software Design Specification) |
| `4_Issues_Report.xlsx` | `1XqXJSbEA9fMpwEMkaSMDZaxznvLSwHjq` | [Mở file](https://drive.google.com/file/d/1XqXJSbEA9fMpwEMkaSMDZaxznvLSwHjq/view) | Theo dõi lỗi và vấn đề tồn đọng |
| `5_Final_Release_Document.docx` | `1B_y8UjakgJq-5KGQTwQeMsBh_ye_oOOK` | [Mở file](https://drive.google.com/file/d/1B_y8UjakgJq-5KGQTwQeMsBh_ye_oOOK/view) | Tài liệu bàn giao cuối kỳ |
| `Bien_ban_hop/` | `10NlLNmCsunvQ3CbFq-sRv4HNp0VMeXh9` | [Mở thư mục](https://drive.google.com/drive/folders/10NlLNmCsunvQ3CbFq-sRv4HNp0VMeXh9) | Biên bản họp nhóm định kỳ |
| `Hop_nhom/` | `1P-5skS3sj55B4CH4Fo8lihxVzPz3MmrH` | [Mở thư mục](https://drive.google.com/drive/folders/1P-5skS3sj55B4CH4Fo8lihxVzPz3MmrH) | Tài nguyên họp nhóm |

---

## 3. Quy ước đồng bộ giữa Drive và Git

- Khi cập nhật schema trên `CVProof.drawio`, nhớ export/cập nhật lại `database/cvproof.sql` (và ảnh ERD export vào `docs/database/` nếu chốt milestone) để cả nhóm luôn chạy cùng một schema.
- Không commit các file `.docx` / `.xlsx` từ `Bo_mau_tai_lieu_do_an` trực tiếp vào Git.
