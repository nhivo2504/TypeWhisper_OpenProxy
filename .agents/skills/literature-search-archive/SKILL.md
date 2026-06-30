---
name: literature-search-archive
description: "Directives for searching scientific preprints and publications on platforms like Archive.org, ArXiv, and Google Scholar."
---

# Literature Search Archive Skill

Sử dụng kỹ năng này khi đóng vai trò là `Lit Review Agent` hoặc các Specialist của Pha 2 để thực hiện tìm kiếm và thu thập các nghiên cứu học thuật, báo cáo vĩ mô một cách hệ thống.

## 1. Tìm kiếm trên Archive.org, ArXiv & Google Scholar
Khi tìm kiếm các nghiên cứu học thuật, báo cáo quốc tế về chính sách du lịch, hãy áp dụng các nguyên tắc sau:
- **Xác định từ khóa song ngữ & Đối chiếu quốc tế**: Luôn thực hiện tìm kiếm song ngữ (tiếng Việt và tiếng Anh) để thu thập đầy đủ cả chính sách gốc của Việt Nam và các nhận định, phản biện của giới chuyên gia, tổ chức quốc tế:
  - *MICE tourism*: `du lịch MICE Việt Nam`, `MICE tourism policy Vietnam`, `convention tourism destination competitiveness`, `meeting incentives conventions exhibitions Vietnam`.
  - *Destination management*: `quản lý điểm đến du lịch Việt Nam`, `destination governance Vietnam`, `tourism carrying capacity Vietnam`, `sức chứa điểm đến`.
  - *Vietnam policy context*: `chính sách visa Việt Nam`, `vietnam visa policy`, `vietnam tourism development strategy`, `chính sách thúc đẩy du lịch Việt Nam`.
  - *Mở rộng chủ đề*: Tập trung chính vào ngành du lịch trước, nhưng sẵn sàng mở rộng sang các lĩnh vực phụ trợ liên quan (kinh tế đêm, vận tải, hàng không, hạ tầng) nếu cần thiết để phục vụ bài nghiên cứu.
- **Ưu tiên dữ liệu cập nhật mới nhất (sau năm 2024)**: 
  - Ưu tiên cao nhất các báo cáo, thông tư, nghị định và tin tức chính thống phát hành từ **năm 2024 trở đi** (sử dụng toán tử thời gian như `after:2023` trên công cụ tìm kiếm).
  - Đối với văn bản pháp luật, luôn đối chiếu để tìm phiên bản sửa đổi, bổ sung mới nhất đang có hiệu lực thực tế thay vì sử dụng luật cũ đã hết hiệu lực.
- **Sử dụng toán tử tìm kiếm nâng cao (Search Operators)**:
  - Để tìm báo cáo chính thức dạng PDF: `filetype:pdf`
  - Để lọc các tổ chức uy tín: `site:worldbank.org`, `site:adb.org`, `site:oecd.org`, `site:wttc.org`.
  - Để lọc báo cáo của chính phủ Việt Nam: `site:gov.vn` hoặc `site:chinhphu.vn`.

---

## 2. Quy trình Trích xuất Siêu dữ liệu (Metadata Extraction)
Mỗi khi tìm thấy một tài liệu phù hợp, Agent phải trích xuất tối thiểu các trường thông tin sau để chuẩn bị cho dữ liệu đầu ra `research_papers`:
1.  **Title (Tiêu đề)**: Tiêu đề đầy đủ của bài báo hoặc báo cáo.
2.  **Author(s) (Tác giả)**: Tên đầy đủ của các tác giả hoặc cơ quan ban hành (ví dụ: World Bank Group).
3.  **Publication Year (Năm xuất bản)**: Năm tài liệu được phát hành.
4.  **Source/URL (Đường dẫn)**: URL trực tiếp dẫn tới tệp PDF hoặc bài viết gốc.
5.  **Abstract/Key Summary (Tóm tắt)**: Tóm tắt ngắn gọn 2-3 câu về nội dung và kết luận chính liên quan đến chính sách của Việt Nam.

---

## 3. Quy định Tôn trọng Bản quyền và Hạn mức
- **Respect Terms of Use**: Không thực hiện tải tự động quá nhanh (rate-limiting) trên Archive.org hoặc các cổng dữ liệu chính phủ để tránh bị chặn IP.
- **Lưu trữ tài liệu thô**: Nếu tải tệp PDF về, hãy lưu vào thư mục `scratch/` của phiên làm việc hiện tại, tuyệt đối không lưu các tệp nhị phân PDF lớn vào kho lưu trữ mã nguồn Git chính của dự án.
