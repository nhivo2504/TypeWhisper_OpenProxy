---
name: backward-mapping
description: "Ex-ante implementation analysis: Backward Mapping, street-level bureaucrat behavior, bargaining & opportunism costs."
---

# Backward Mapping — Kỹ năng Phân tích Dự báo Thực thi

Sử dụng kỹ năng này khi đóng vai `research_writer_agent` để dự báo rủi ro thực thi chính sách **trước khi** chính sách được ban hành (ex-ante analysis).

> **Nguyên tắc cốt lõi**: Một chính sách có thiết kế hoàn hảo vẫn có thể thất bại do sự kháng cự của bộ máy thực thi hoặc do thiếu nguồn lực.

---

## 1. Kỹ thuật Lập bản đồ ngược (Backward Mapping — Elmore, 1979/1980)

Thay vì dự báo từ trên xuống (top-down), kỹ thuật này **dự báo từ điểm cuối** của chuỗi cung ứng chính sách ngược lên trên.

### Quy trình 4 bước:

1. **Xác định điểm cuối chuỗi thực thi**: Ai là người trực tiếp triển khai chính sách tại hiện trường? (Ví dụ: cán bộ sở du lịch cấp huyện, nhân viên quầy visa, thanh tra thị trường.)

2. **Phân tích hành vi "quan liêu cấp cơ sở" (Street-level Bureaucrats)**:
   - **Động cơ**: Họ có lợi ích gì khi tuân thủ? Khi không tuân thủ?
   - **Năng lực**: Họ có đủ kỹ năng, nguồn lực và thẩm quyền?
   - **Rào cản**: Những quy trình hành chính nào cản trở việc thực thi? (Pülzl & Treib, 2007)

3. **Lượng hóa chi phí mặc cả và trục lợi**:
   - **Chi phí mặc cả** (Bargaining Costs): Chi phí đàm phán giữa các cấp chính quyền, giữa công và tư.
   - **Chi phí trục lợi** (Opportunism Costs): Nguy cơ lợi dụng chính sách cho mục đích riêng (Weimer & Vining, 2017).

4. **Vòng lặp phản hồi về Bước 5**: Nếu phân tích backward mapping phát hiện rủi ro thực thi nghiêm trọng, **bắt buộc quay lại** điều chỉnh cấu trúc giải pháp cho khả thi hơn.

---

## 2. Ma trận Đánh giá Khả thi Thực thi

Agent **bắt buộc** phải xây dựng ma trận sau cho mỗi phương án chính sách đề xuất:

| Tiêu chí | Phương án A | Phương án B | Phương án C |
| :--- | :--- | :--- | :--- |
| **Tính rõ ràng** — Chính sách có đủ cụ thể để thực thi không? | | | |
| **Nguồn lực** — Ngân sách và nhân lực có sẵn không? | | | |
| **Thẩm quyền** — Cơ quan nào chịu trách nhiệm? Có đủ thẩm quyền pháp lý? | | | |
| **Kháng cự cơ sở** — Mức độ kháng cự dự kiến từ street-level bureaucrats? | | | |
| **Chi phí mặc cả** — Số bên liên quan cần đàm phán? Độ phức tạp? | | | |
| **Chi phí trục lợi** — Nguy cơ lạm dụng chính sách? | | | |
| **Khả thi chính trị** — Mức độ ủng hộ từ liên minh vận động hiện tại? | | | |

---

## 3. Đầu ra Bắt buộc

Kết quả phân tích được tích hợp vào `current_draft`, bao gồm:

1. **Sơ đồ Chuỗi Thực thi Ngược**: Biểu đồ từ điểm cuối → các cấp trung gian → cấp ra quyết định.
2. **Ma trận Đánh giá Khả thi**: Bảng so sánh các phương án theo tiêu chí thực thi.
3. **Danh sách Rủi ro Thực thi**: Các điểm nghẽn cụ thể được xác định, kèm xác suất và mức độ tác động.
4. **Đề xuất Điều chỉnh**: Các thay đổi cần thiết cho thiết kế giải pháp (nếu có).

---

## Nguồn Tham khảo Học thuật

- Elmore, R. F. (1979-1980). Backward mapping: Implementation research and policy decisions. *Political Science Quarterly*, 94(4), 601-616.
- Pülzl, H., & Treib, O. (2007). Implementing public policy. In F. Fischer, G. J. Miller, & M. S. Sidney (Eds.), *Handbook of Public Policy Analysis*. CRC Press.
- Weimer, D. L., & Vining, A. R. (2017). *Policy Analysis: Concepts and Practice* (6th ed.). Routledge.
