---
name: monitoring-evaluation
description: "Thiết kế Tiêu chí Đánh giá và Giám sát (Monitoring & Evaluation Framework Design) trong Phân tích Chính sách Công."
---

# Monitoring & Evaluation — Kỹ năng Thiết kế Khung Giám sát & Đánh giá

Sử dụng kỹ năng này khi đóng vai `research_writer_agent` ở **Bước 7** để thiết lập cơ chế phản hồi, thu thập dữ liệu nền và đo lường hiệu suất thực tế của chính sách sau khi ban hành.

> **Nguyên tắc cốt lõi**: Nhà phân tích không chờ chính sách thất bại mới đánh giá, mà phải thiết lập khung giám sát **ngay từ giai đoạn thiết kế giải pháp** (Wollmann, 2007).

---

## 1. Thiết lập Cơ sở Dữ liệu Nền (Baseline Data)

- **Định nghĩa**: Ghi nhận trạng thái của các biến số chính trước khi có sự can thiệp của chính sách.
- **Yêu cầu**:
  - Thu thập dữ liệu lịch sử tối thiểu 3-5 năm gần nhất.
  - Phân tách dữ liệu theo nhóm đối tượng, khu vực địa lý để tránh sai số trung bình.
  - Đảm bảo dữ liệu nền đủ độ tin cậy để làm mốc đối chiếu cho các phân tích so sánh trước-sau (pre-post analysis) hoặc phân tích thực nghiệm (Difference-in-Differences - DiD) sau này.

---

## 2. Hệ thống Chỉ số Đo lường Hiệu suất (Performance Indicators)

Bắt buộc xây dựng bộ chỉ số theo mô hình Logic (Logic Model) gồm 3 cấp độ:

### 2.1. Chỉ số Đầu ra (Output Indicators)
- Đo lường trực tiếp các sản phẩm, dịch vụ hoặc hoạt động được tạo ra bởi chính sách.
- *Đặc điểm*: Dễ định lượng, nằm trong tầm kiểm soát trực tiếp của bộ máy thực thi.
- *Ví dụ*: Số lượng hội nghị du lịch MICE được hỗ trợ kinh phí; số lượt cán bộ được tập huấn về chuyển đổi số du lịch.

### 2.2. Chỉ số Kết quả (Outcome Indicators)
- Đo lường sự thay đổi về hành vi, năng lực hoặc lợi ích trực tiếp của nhóm đối tượng mục tiêu.
- *Đặc điểm*: Thể hiện tác động trung hạn, chịu ảnh hưởng bởi các yếu tố bên ngoài.
- *Ví dụ*: Tỷ lệ tăng trưởng lượng khách du lịch MICE quốc tế; mức độ hài lòng của doanh nghiệp đối với thủ tục cấp phép sự kiện.

### 2.3. Chỉ số Tác động (Impact Indicators)
- Đo lường các thay đổi mang tính vĩ mô, dài hạn ở cấp độ ngành hoặc toàn nền kinh tế.
- *Đặc điểm*: Khó định lượng trực tiếp, cần các mô hình kinh tế lượng để bóc tách tác động.
- *Ví dụ*: Đóng góp của du lịch MICE vào GRDP của địa phương; tốc độ tăng trưởng doanh thu du lịch toàn ngành.

---

## 3. Thiết kế Đánh giá (Evaluation Design)

### 3.1. Đánh giá Quá trình (Ongoing / Process Evaluation)
- **Tần suất**: Định kỳ (Hàng quý/Hàng năm).
- **Mục tiêu**: Giám sát việc tuân thủ quy trình thực thi, phát hiện sớm các rào cản hành chính hoặc sự kháng cự từ cấp cơ sở (street-level bureaucrats).
- **Phương pháp**: Phỏng vấn sâu, khảo sát nhanh doanh nghiệp, kiểm toán quy trình.

### 3.2. Đánh giá Tổng kết (Summative / Ex-post Evaluation)
- **Tần suất**: Cuối kỳ chính sách (sau 3 hoặc 5 năm).
- **Mục tiêu**: Xác định xem chính sách có đạt được các mục tiêu cốt lõi hay không và lượng hóa hiệu quả kinh tế - xã hội thực tế.
- **Phương pháp**: Phân tích chi phí - lợi ích thực tế (ex-post CBA), các mô hình tác động thực nghiệm (DiD, Synthetic Control).

---

## 4. Phát hiện Ngoại ứng Không Mong muốn (Unintended Consequences)

- Thiết lập cơ chế **thu thập thông tin phản hồi chủ động** từ hiện trường (mở các kênh đối thoại, khảo sát độc lập).
- Nhận diện sớm các tác động tiêu cực ngoài dự kiến (ví dụ: chính sách ưu đãi du lịch MICE vô tình gây quá tải hạ tầng đô thị hoặc đẩy giá dịch vụ cục bộ).
- Tạo **vòng lặp phản hồi** (feedback loop) để kiến nghị điều chỉnh thiết kế giải pháp hoặc cơ chế thực thi khi các chỉ số vượt ngưỡng an toàn.

---

## 5. Đầu ra Bắt buộc

Khung M&E thiết kế bởi Agent phải được thể hiện dưới dạng bảng cấu trúc trong `current_draft`:

| Mục tiêu Chính sách | Chỉ số (KPI) | Loại chỉ số (Output/Outcome/Impact) | Nguồn dữ liệu & Tần suất thu thập | Giá trị Nền (Baseline) | Mục tiêu hướng tới (Target) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| *Ví dụ: Phát triển MICE* | *Lượt khách MICE quốc tế* | *Outcome* | *Sở Du lịch / Hàng năm* | *150.000 lượt (2024)* | *300.000 lượt (2027)* |

---

## Nguồn Tham khảo Học thuật

- Wollmann, H. (2007). Policy Evaluation and Evaluation Research. In F. Fischer, G. J. Miller, & M. S. Sidney (Eds.), *Handbook of Public Policy Analysis*. CRC Press.
- Wholey, J. S., Hatry, H. P., & Newcomer, K. E. (2010). *Handbook of Practical Program Evaluation* (3rd ed.). Jossey-Bass.
