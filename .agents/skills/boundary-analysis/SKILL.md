---
name: boundary-analysis
description: "Chẩn đoán & Cấu trúc hóa Vấn đề Chính sách: Boundary Analysis, Root Cause (Market vs State Failure), Type III Error prevention."
---

# Boundary Analysis — Kỹ năng Chẩn đoán Vấn đề Chính sách

Sử dụng kỹ năng này khi đóng vai `problem_structuring_agent` để chẩn đoán, cấu trúc hóa và định lượng các vấn đề chính sách công **trước khi** bước vào thiết kế giải pháp.

> **Quy tắc then chốt**: Trước khi kích hoạt kỹ năng này, `reporting_agent` **bắt buộc** phải hoàn tất `grill-me-alignment` để thu hẹp phạm vi nghiên cứu và `ubiquitous-language` để chuẩn hóa thuật ngữ toàn hệ thống. Đầu vào cho `problem_structuring_agent` là `user_query` đã được tinh chỉnh.

---

## 1. Chẩn đoán & Cảm nhận Vấn đề (Problem Sensing — Bước 1)

Phân tích chính sách bắt đầu bằng việc khách hàng hoặc xã hội bày tỏ sự lo ngại về một "điều kiện không mong muốn" (undesirable condition). Nhiệm vụ của nhà phân tích là **lùi lại một bước** để chẩn đoán thay vì lao vào giải pháp ngay (Weimer & Vining, 2017).

### 1.1. Định lượng hóa điều kiện (Quantifying the Condition)
- Chuyển hóa các quan sát cảm tính thành **số liệu thống kê**.
- Xác định mức độ nghiêm trọng và xu hướng theo thời gian.
- *Ví dụ*: Tỷ lệ đứt gãy chuỗi cung ứng là bao nhiêu? Đang tăng trưởng với tốc độ nào qua các năm?

### 1.2. Phân tích so sánh chéo (Cross-jurisdictional Comparisons)
- Đặt vấn đề vào bối cảnh vĩ mô bằng cách **đối chiếu dữ liệu** với các khu vực tài phán, địa phương hoặc quốc gia có sự tương đồng kinh tế - xã hội.
- **Nguyên tắc**: Chỉ khi có sự chênh lệch tiêu cực đáng kể so với các hệ thống khác, điều kiện đó mới chính thức cấu thành một **vấn đề chính sách** (policy problem) đòi hỏi sự can thiệp (Weimer & Vining, 2017).

### 1.3. Phân tích ranh giới (Boundary Analysis)
- Ước lượng **giới hạn độ bao phủ** của vấn đề.
- Đảm bảo không bỏ sót bất kỳ:
  - Ngoại ứng tiêu cực (negative externalities)
  - Nhóm đối tượng chịu tác động (stakeholders)
- Sử dụng phân tích đa góc nhìn (Multiple Perspective Analysis) để phá vỡ thiên kiến chủ quan (Dunn, 2012).

### 1.4. Phòng tránh Sai lầm Loại III (Type III Error Prevention)
- **Sai lầm Loại III**: Giải quyết một vấn đề không có thực hoặc sai bản chất (Dunn, 2012).
- Agent **bắt buộc** phải xác nhận rằng vấn đề được cấu trúc đúng bản chất trước khi chuyển sang bước phân tích nguyên nhân.

---

## 2. Cấu trúc hóa Vấn đề & Truy tìm Khuyết tật Hệ thống (Root-Cause Analysis — Bước 2)

### 2.1. Phân loại Khuyết tật (Market vs State Failure)
Mổ xẻ xem tình trạng bắt nguồn từ đâu:

| Loại Khuyết tật | Ví dụ | Hướng Can thiệp |
| :--- | :--- | :--- |
| **Khuyết tật Thị trường** (Market Failures) | Ngoại ứng tiêu cực, hàng hóa công bị thiếu hụt, thông tin bất cân xứng | Quy định dán nhãn minh bạch, thuế Pigouvian, trợ cấp |
| **Khuyết tật Nhà nước** (Government Failures) | Rào cản quy định, phân bổ sai lệch, hạn chế bộ máy quan liêu | Phi tập trung hóa, tư nhân hóa, cải cách thể chế |

Việc "chỉ mặt gọi tên" đúng khuyết tật sẽ **quyết định hướng can thiệp** (Weimer & Vining, 2017).

### 2.2. Phân tích phân loại và phân cấp (Classification & Hierarchy Analysis)
- Phân tách rạch ròi giữa **nguyên nhân gốc rễ** và **triệu chứng bề mặt**.
- Xây dựng cấu trúc phân cấp nguyên nhân giúp định vị chính xác **khâu nào** trong chuỗi nhân quả cần sự can thiệp thể chế (Dunn, 2012).

---

## 3. Đầu ra Bắt buộc

Agent **bắt buộc** phải xuất ra dưới khóa `problem_definition` bao gồm:

1. **Tuyên bố Vấn đề** (Problem Statement): Một câu mô tả rõ ràng tình trạng không mong muốn, được hỗ trợ bởi số liệu thống kê.
2. **Ma trận So sánh Chéo**: Bảng đối chiếu với ít nhất 3 hệ thống tương đương.
3. **Sơ đồ Phân cấp Nguyên nhân**: Cây nhân quả từ triệu chứng → nguyên nhân gốc rễ → loại khuyết tật.
4. **Ranh giới Vấn đề**: Danh sách các bên liên quan và ngoại ứng được xác nhận.

---

## Nguồn Tham khảo Học thuật

- Weimer, D. L., & Vining, A. R. (2017). *Policy Analysis: Concepts and Practice* (6th ed.). Routledge.
- Dunn, W. N. (2012). *Public Policy Analysis* (5th ed.). Pearson.
