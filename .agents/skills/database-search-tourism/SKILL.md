---
name: database-search-tourism
description: "Specialized skill for querying official tourism databases (GSO, VNAT portals) and extracting qualitative/quantitative destination datasets."
---

# Database Search Tourism Skill

Sử dụng kỹ năng này khi đóng vai trò là `Government Data Specialist` hoặc `Specialized Tourism Data Agent` để truy vấn và cấu trúc các số liệu thống kê du lịch Việt Nam.

## 1. Bản đồ Cơ sở Dữ liệu Thống kê Du lịch Việt Nam
Khi thu thập số liệu định lượng, hãy tập trung vào các nguồn dữ liệu chính thức sau:
- **Cục Du lịch Quốc gia Việt Nam (VNAT - vietnamtourism.gov.vn)**:
  - Dữ liệu lượng khách inbound quốc tế hàng tháng (phân rã theo quốc tịch/thị trường).
  - Báo cáo thường niên du lịch Việt Nam.
  - Số liệu về cơ sở lưu trú (khách sạn 3-5 sao), số lượng hướng dẫn viên du lịch và doanh nghiệp lữ hành quốc tế.
- **Tổng cục Thống kê Việt Nam (GSO - gso.gov.vn)**:
  - Chỉ số giá tiêu dùng (CPI) nhóm dịch vụ du lịch, ăn uống, đi lại.
  - GDP ngành du lịch đóng góp vào kinh tế quốc gia.
  - Doanh thu dịch vụ lưu trú, ăn uống và du lịch lữ hành theo quý/năm.
- **Niên giám Thống kê các Tỉnh/Thành phố lớn (Đà Nẵng, Khánh Hòa, Quảng Ninh, Hà Nội, TP.HCM)**:
  - Báo cáo tình hình kinh tế - xã hội địa phương.
  - Doanh thu du lịch điểm đến cụ thể.
- **Nguồn tài liệu phân tích rào cản chính sách & đứt gãy thể chế**:
  - **Kiểm toán Nhà nước (SAV - sav.gov.vn)**: Báo cáo kiểm toán Quỹ Hỗ trợ Phát triển Du lịch, báo cáo kiểm toán ngân sách chi cho hoạt động xúc tiến du lịch.
  - **Liên đoàn Thương mại và Công nghiệp Việt Nam (VCCI - vcci.com.vn)**: Các báo cáo đánh giá năng lực cạnh tranh cấp tỉnh (PCI), báo cáo kiến nghị của doanh nghiệp về rào cản hành chính du lịch.
  - **Hiệp hội Du lịch Việt Nam (VITA - vista.vn)**: Báo cáo thường niên, kiến nghị của các doanh nghiệp lữ hành và MICE gửi Chính phủ.
  - **Báo cáo Giám sát của Quốc hội**: Các chuyên đề giám sát về việc thực thi Luật Du lịch 2017 và hiệu quả chi tiêu đầu tư công cho hạ tầng du lịch.

---

## 2. Quy trình Xử lý và Cấu trúc Số liệu Thô
Dữ liệu trên các website của Việt Nam thường ở dạng bảng biểu HTML hoặc tệp Excel (.xlsx). Khi thu thập, Agent phải:
1.  **Hạn mốc thời gian và Quy tắc Ưu tiên**:
    *   **Ưu tiên hàng đầu**: Số liệu thống kê được công bố sau năm 2023 (từ năm **2024 trở đi**).
    *   **Ngưỡng lùi (Fallback)**: Trong trường hợp không tìm thấy số liệu sau 2023, chỉ phép khai thác số liệu cũ nhất từ năm **2021 trở đi** (giới hạn tối đa 5 năm kể từ năm hiện tại 2026). Tuyệt đối không sử dụng dữ liệu trước năm 2021.
2.  **Đồng bộ chu kỳ thời gian (Period Alignment)**:
    *   Khi đưa dữ liệu vào so sánh, đối chiếu hoặc chạy hồi quy, **bắt buộc các chuỗi dữ liệu phải cùng kỳ thời gian** (ví dụ: không được so sánh doanh thu khách sạn của năm 2024 với lượt khách quốc tế của năm 2025).
3.  **Lọc dữ liệu rác**: Lược bỏ các tiêu đề thừa, chân trang và chuyển hóa cấu trúc bảng về dạng JSON hoặc bảng Markdown sạch.
4.  **Trích dẫn nguồn và URL trực tiếp**: Mỗi số liệu hoặc chuỗi số liệu được trích xuất phải đi kèm với tên cơ quan ban hành, năm công bố và liên kết URL trực tiếp chính xác của trang thông tin điện tử hoặc tệp gốc chứa số liệu đó để lưu trữ vào sources-vietnam-tourism-mice-2024.md.
5.  **Chuẩn hóa đơn vị đo lường**:
    *   Lượt khách: Quy đổi đồng nhất về đơn vị **Lượt khách** (không nhầm lẫn giữa khách quốc tế inbound và khách nội địa).
    *   Doanh thu: Quy đổi đồng nhất về đơn vị **Tỷ VNĐ** hoặc quy đổi sang **Triệu USD** theo tỷ giá trung bình năm đó.
6.  **Điền khuyết dữ liệu (Missing Data handling)**: Nếu số liệu tháng bị khuyết, hãy ghi chú rõ và sử dụng phép nội suy tuyến tính dựa trên dữ liệu các năm trước hoặc đánh giá trung bình quý, không tự ý bịa số liệu.
