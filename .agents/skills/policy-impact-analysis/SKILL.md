---
name: policy-impact-analysis
description: "Guidelines and mathematical formulas for conducting RIA, CBA, CEA, and M&E Framework Design in public policy analysis."
---

# Policy Impact Analysis Skill

Sử dụng kỹ năng này khi đóng vai trò là `Policy Impact Analyst` để tính toán định lượng tác động của chính sách du lịch, điểm đến và inbound tại Việt Nam.

## 1. RIA (Regulatory Impact Assessment - Đánh giá tác động chính sách)
Khi thực hiện RIA, bạn phải phân tích 3 khía cạnh tác động chính:
- **Tác động Kinh tế (Economic Impact)**:
  - Tốc độ tăng trưởng lượng khách inbound, doanh thu du lịch.
  - Chi phí tuân thủ chính sách của doanh nghiệp (Compliance Costs).
  - Chi phí hành chính của bộ máy nhà nước (Administrative Costs).
- **Tác động Xã hội (Social Impact)**:
  - Tạo việc làm cho cộng đồng bản địa.
  - Ảnh hưởng đến bình đẳng giới, văn hóa vùng miền.
- **Tác động Môi trường (Environmental Impact)**:
  - Áp lực tải của điểm đến (overtourism).
  - Lượng rác thải, xử lý nước thải du lịch.

---

## 2. CBA (Cost-Benefit Analysis - Phân tích Chi phí - Lợi ích)
Phân tích CBA bắt buộc phải được lượng hóa bằng dòng tiền (monetized) để tính thặng dư xã hội:
- **Xác định các bên liên quan (Stakeholders)**: Du khách (inbound), Doanh nghiệp lữ hành/khách sạn, Nhà nước, Cộng đồng bản địa.
- **Lượng hóa Lợi ích (Benefits - B)**:
  - Tăng thặng dư tiêu dùng (Consumer Surplus) của du khách khi chất lượng dịch vụ hoặc visa tốt hơn.
  - Tăng thặng dư sản xuất (Producer Surplus/Doanh thu ròng) của chuỗi cung ứng du lịch.
  - Tăng nguồn thu thuế/phí trực tiếp cho ngân sách nhà nước.
- **Lượng hóa Chi phí (Costs - C)**:
  - Chi phí đầu tư cơ sở hạ tầng du lịch.
  - Chi phí cơ hội (Opportunity Costs) của việc chuyển đổi mục đích sử dụng đất/nguồn lực.
  - Tổn thất vô ích của xã hội (Social Deadweight Loss - DWL) do các rào cản chính sách hành chính gây ra.
- **Công thức NPV (Net Present Value)**:
  $$NPV = \sum_{t=0}^{n} \frac{B_t - C_t}{(1 + r)^t}$$
  Trong đó:
  - $B_t$: Lợi ích tại năm $t$.
  - $C_t$: Chi phí tại năm $t$.
  - $r$: Tỷ lệ chiết khấu xã hội (Social Discount Rate - thường áp dụng 8-10% tại Việt Nam).
  - $n$: Vòng đời phân tích chính sách (thường là 5, 10 hoặc 20 năm).

---

## 3. CEA (Cost-Effectiveness Analysis - Phân tích Chi phí - Hiệu quả)
Sử dụng CEA khi lợi ích đầu ra không thể lượng hóa bằng dòng tiền trực tiếp mà đo bằng một đơn vị hiệu quả phi tiền tệ (non-monetary indicator):
- **Chỉ số hiệu quả (Effectiveness Indicator - E)**:
  - Số lượng lượt khách MICE quốc tế thu hút thêm.
  - Số ngày lưu trú trung bình tăng thêm của khách inbound.
  - Mức độ hài lòng của du khách (NPS - Net Promoter Score).
- **Công thức CER (Cost-Effectiveness Ratio)**:
  $$CER = \frac{\Delta C}{\Delta E}$$
  Trong đó:
  - $\Delta C$: Chi phí tăng thêm của phương án chính sách mới so với hiện trạng.
  - $\Delta E$: Hiệu quả tăng thêm của phương án chính sách mới so với hiện trạng.
  - *Nguyên tắc lựa chọn*: Phương án có CER thấp nhất là phương án tối ưu nhất.

---

### Nguồn Tham khảo Học thuật

- Miller, G. J., & Robbins, D. (2007). Cost-Benefit Analysis. In *Handbook of Public Policy Analysis*. CRC Press.
