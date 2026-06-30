---
name: ecosystem-causal-mapping
description: "Lập bản đồ hệ sinh thái chính sách, Advocacy Coalition Framework, Causal Stories, và Mobilization of Bias."
---

# Ecosystem & Causal Mapping — Kỹ năng Lập bản đồ Hệ sinh thái Chính sách

Sử dụng kỹ năng này khi đóng vai `lit_review_agent` hoặc `detail_extractor_agent` để phân tích hệ sinh thái chính sách và giải mã các câu chuyện nhân quả đang chi phối dư luận.

---

## Module 1: Lập bản đồ Hệ sinh thái & Bối cảnh Vĩ mô (Bước 3)

### 1.1. Khung Liên minh Vận động (Advocacy Coalition Framework)
Mọi vấn đề đều bị kìm kẹp hoặc thúc đẩy bởi các yếu tố lịch sử và thể chế. Agent phải phác họa được:

- **Tham số tương đối ổn định** (Relatively Stable Parameters):
  - Cấu trúc hiến định và thể chế
  - Phân bổ nguồn lực tự nhiên
  - Các giá trị văn hóa - xã hội cốt lõi
  - Cấu trúc xã hội cơ bản (Weible & Sabatier, 2007)

- **Hệ sinh thái chính sách** (Policy Subsystem):
  - Xác định hàng trăm tác nhân từ các cấp chính quyền, khối tư nhân, viện nghiên cứu và truyền thông
  - Phân tích cách các nhóm lợi ích cạnh tranh để **định hình lại chính sách** (Weible & Sabatier, 2007)

### 1.2. Phân tích Quyền lực & Thiết lập Nghị sự (Agenda Setting)
- Áp dụng khái niệm **"huy động thiên lệch"** (mobilization of bias) để giải mã:
  - Tại sao vấn đề bị ách tắc?
  - Cách thức cấu trúc quyền lực hiện tại kìm hãm hoặc loại bỏ những vấn đề bất lợi cho nhóm lợi ích (in-groups) ra khỏi chương trình nghị sự (Birkland, 2007)
  - Nhóm yếu thế nào đang bị bỏ qua?

---

## Module 2: Giải mã Câu chuyện Nhân quả & Thiết lập Nghị sự (Bước 4)

### 2.1. Phân tích Câu chuyện Nhân quả (Causal Stories)
Cùng một hiện tượng xã hội nhưng mỗi nhóm lợi ích sẽ định nghĩa nó theo một cách khác nhau:

| Loại Quy kết Nhân quả | Ví dụ | Hàm ý Chính sách |
| :--- | :--- | :--- |
| **Lỗi cơ học** (Mechanical) | Hệ thống tự nhiên hỏng | Can thiệp kỹ thuật |
| **Tai nạn** (Accidental) | Rủi ro ngẫu nhiên | Bảo hiểm, phòng ngừa |
| **Vô tình** (Inadvertent) | Hệ quả không lường trước | Giáo dục, thông tin |
| **Cố ý** (Intentional) | Hành vi có chủ đích | Chế tài, kiểm soát |

Cách xã hội định nghĩa nguyên nhân sẽ **dẫn hướng trực tiếp** đến giải pháp chính sách nào sẽ được ưu tiên (Birkland, 2007).

### 2.2. Phân tích giả định & Lập bản đồ lập luận (Assumption Analysis & Argument Mapping)
- Hệ thống hóa và kiểm chứng tính logic khắt khe của các giả định tiềm ẩn đằng sau các tuyên bố chính sách.
- Bản đồ lập luận rà soát tính xác đáng của các cơ sở lý luận.
- **Bóc trần ngụy biện logic** hoặc lỗ hổng trong quy kết nguyên nhân - kết quả (Dunn, 2012).

### 2.3. Phương pháp Phân tích đa góc nhìn (Multiple Perspective Analysis)
- Mổ xẻ vấn đề qua lăng kính của **nhiều nhóm lợi ích** và hệ thống giá trị khác nhau.
- Phá vỡ sự thiên kiến chủ quan (bias) của nhà phân tích.
- Đảm bảo tính đa chiều trong việc xác định căn nguyên (Dunn, 2012).

---

## 3. Đầu ra Bắt buộc

Agent phải xuất ra bổ sung vào `raw_metrics` các thành phần sau:

1. **Bản đồ Hệ sinh thái Chính sách**: Sơ đồ các nhóm tác nhân, liên minh, và luồng quyền lực.
2. **Ma trận Câu chuyện Nhân quả**: Bảng đối chiếu cách các nhóm khác nhau quy kết nguyên nhân.
3. **Danh sách Thiên lệch được Phát hiện**: Các vấn đề hoặc nhóm đang bị huy động thiên lệch loại ra khỏi nghị sự.
4. **Bản đồ Lập luận**: Sơ đồ logic các giả định → bằng chứng → kết luận, đánh dấu các điểm yếu.

---

## Nguồn Tham khảo Học thuật

- Weible, C. M., & Sabatier, P. A. (2007). A guide to the advocacy coalition framework. In F. Fischer, G. J. Miller, & M. S. Sidney (Eds.), *Handbook of Public Policy Analysis*. CRC Press.
- Birkland, T. A. (2007). Agenda setting in public policy. In F. Fischer, G. J. Miller, & M. S. Sidney (Eds.), *Handbook of Public Policy Analysis*. CRC Press.
- Dunn, W. N. (2012). *Public Policy Analysis* (5th ed.). Pearson.
