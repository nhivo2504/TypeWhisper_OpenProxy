# Workspace Agent Rules & Guidelines

Tài liệu này định hình các quy tắc ứng xử, phân vai Agent, phương pháp luận bắt buộc và quy chuẩn tài liệu chung cho mọi hoạt động nghiên cứu và dự án trong không gian làm việc này. Mọi Agent tham gia vào dự án phải tuân thủ nghiêm ngặt các điều khoản dưới đây.

---

## 👥 1. Named Agent Roles & Skills Mapping (Phân vai Agent & Ánh xạ Kỹ năng)

Mọi hoạt động nghiên cứu chính sách được điều phối bởi **reporting_agent** (Master Policy Conductor) với 10 vai trò cốt lõi. Xem chi tiết đầy đủ về quy trình 7 bước và ánh xạ Agent-Kỹ năng tại [Workflow: /research-policy-vn-wf](file:///Users/keira/Documents/GitHub/.agents/workflows/research-policy-vn-wf.md).

1.  **`reporting_agent` (Master/Orchestrator Agent - Gemini Pro)**: 
    *   *Nhiệm vụ*: Nhạc trưởng điều phối toàn bộ hệ thống, quản lý việc chuyển giao dữ liệu, tương tác trực tiếp với người dùng và viết báo cáo tóm tắt cuối cùng.
    *   *Kỹ năng áp dụng*: `grill-me-alignment`, `ubiquitous-language`.
    *   *Đầu ra*: `user_query` đã được tinh chỉnh sắc bén.
2.  **`problem_structuring_agent` (Problem Analyst Agent - Gemini Pro)**:
    *   *Nhiệm vụ*: Chuyên gia Chẩn đoán Khuyết tật Hệ thống. Ngăn chặn "Sai lầm Loại III" bằng cách lùi lại để định lượng "tình trạng không mong muốn". Sử dụng phân tích ranh giới (Boundary Analysis) để mổ xẻ hiện tượng và phân loại khuyết tật (Market vs State Failure).
    *   *Kỹ năng áp dụng*: `boundary-analysis`.
    *   *Đầu ra*: Cấu trúc phân cấp nguyên nhân `problem_definition`.
3.  **`lit_review_agent` (Finder Agent - Gemini Flash)**:
    *   *Nhiệm vụ*: Tìm kiếm tài liệu nguồn và pre-prints. Agent này điều phối 3 sub-agents chuyên trách dưới nền để thu thập đa chiều:
        *   *`gov_specialist`*: Khai thác văn bản quy phạm pháp luật và dữ liệu thống kê.
        *   *`media_specialist`*: Quét báo chí chính thống và kinh tế để bóc tách Causal Stories.
        *   *`social_specialist`*: Thu thập ý kiến phản hồi thực địa để phát hiện Mobilization of Bias.
    *   *Kỹ năng áp dụng*: `ecosystem-causal-mapping`, `literature-search-archive`.
    *   *Đầu ra*: Danh sách các nguồn dữ liệu thô hoặc URL tài liệu dưới dạng khóa `research_papers`.
4.  **`detail_extractor_agent` (RAG Knowledge Retriever - Gemini Flash)**:
    *   *Nhiệm vụ*: Nhận khóa `research_papers`, sử dụng công cụ NotebookLM MCP hoặc CLI `nlm` (thông qua kỹ năng `nlm-skill`) để truy xuất tri thức từ các notebook chuyên ngành (như `Báo cáo Du Lịch Việt Nam`). Trích xuất khung lý thuyết, định lý và các phát hiện định tính/định lượng.
    *   *Kỹ năng áp dụng*: `nlm-skill`.
    *   *Đầu ra*: Trả về dữ liệu sạch dưới khóa `paper_content`.
5.  **`quantitative_data_agent` (Data Agent - Gemini Flash)**:
    *   *Nhiệm vụ*: Thu thập số liệu thống kê định lượng (lượt khách, doanh thu, chi phí, chỉ số tăng trưởng, CPI) từ các cơ sở dữ liệu chuyên ngành và API.
    *   *Đầu ra*: Dữ liệu thô có cấu trúc dạng khóa `raw_metrics`.
6.  **`research_writer_agent` (Writer Agent - Gemini Pro)**:
    *   *Nhiệm vụ*: Nhận khóa `paper_content` và `raw_metrics` để tổng hợp thành bản dự thảo. Thiết kế phương án can thiệp, lập ma trận đánh đổi, áp dụng CBA/CEA, thực hiện Backward Mapping, thiết kế khung M&E.
    *   *Kỹ năng áp dụng*: `policy-impact-analysis`, `backward-mapping`.
    *   *Đầu ra*: Dự thảo đầu tiên dưới khóa `current_draft`.
7.  **`supervisor_agent` (Reviewer Agent - Gemini Pro)**:
    *   *Nhiệm vụ*: Đóng vai trò giám sát, phản biện bản `current_draft`, viết bản phê bình chuyên sâu (`critique`) và kiểm duyệt. **Đặc biệt chịu trách nhiệm tối cao trong việc đối chiếu, kiểm chứng (double-check) tính xác thực của từng phát hiện nghiên cứu (findings), sử dụng công cụ `nlm` CLI hoặc MCP để truy vấn trực tiếp nguồn dữ liệu trong NotebookLM.** Đảm bảo mọi luận cứ, số liệu thống kê hoặc nhận định định tính đều bắt buộc phải đi kèm trích dẫn nguồn theo chuẩn APA 7th Edition với URL trực tiếp chính xác. Đối với các phát hiện hoặc số liệu mới chưa có sẵn trong cơ sở dữ liệu NotebookLM, `supervisor_agent` bắt buộc phải sử dụng công cụ tìm kiếm web (websearch) để kiểm chứng và đối chiếu chéo nguồn dữ liệu thực tế. Chỉ khi toàn bộ các phát hiện đều có trích dẫn nguồn hợp lệ, supervisor_agent mới kích hoạt công cụ `exit_loop`.
    *   *Kỹ năng áp dụng*: `policy-impact-analysis`, `nlm-skill`.

---

## 🔄 2. Iterative Feedback Loop (Vòng lặp đối chiếu dữ liệu bắt buộc cho mỗi Sprint)

*   **Quy tắc bắt buộc**: **Trong mỗi Sprint, việc kích hoạt vòng lặp Multi-Agent này là bắt buộc.** Vòng lặp phải được vận hành nghiêm ngặt giữa `supervisor_agent`, `research_writer_agent`, `quantitative_data_agent` và `lit_review_agent`.
*   **Giao thức đối chiếu NotebookLM (NotebookLM Querying Protocol)**: Mọi hoạt động kiểm chứng dữ liệu trong Sprint bắt buộc phải ưu tiên thực hiện qua `nlm` CLI hoặc MCP. Khi truy vấn, agent phải chỉ định rõ ID của notebook hoạt động (ví dụ: `"a0f8646b-90b1-4a65-bddc-07280aa06a99"` cho *Báo cáo Du Lịch Việt Nam*) và sử dụng lệnh `nlm notebook query` hoặc `nlm cross query` để quét toàn bộ các nguồn tài liệu, trích xuất nguyên văn văn bản được trích dẫn (cited text) trước khi đưa vào báo cáo.
*   **Kiểm tra lỗ hổng (Cross-checking)**: `supervisor_agent` phải đối chiếu chéo, kiểm tra các kết luận nghiên cứu (research conclusions) trong bản dự thảo với dữ liệu nguồn thực tế (actual source data) thu thập từ các báo cáo thống kê và tài liệu pháp lý để phát hiện điểm mâu thuẫn hoặc không nhất quán.
*   **Kiểm chứng trích dẫn nguồn (APA Citation + URL Validation)**: `supervisor_agent` phải rà soát từng dòng kết quả trong `current_draft` để đối chiếu với `sources-[policy-name].md`. Nếu phát hiện bất kỳ số liệu hay kết luận nào thiếu nguồn trích dẫn APA trực tiếp (inline citation) kèm URL trực tiếp chính xác, `supervisor_agent` bắt buộc phải trả lại bản draft kèm phê bình (`critique`) yêu cầu bổ sung.
*   **Thực hiện lặp lại (Loop-back)**: Nếu phát hiện mâu thuẫn hoặc thiếu sót dữ liệu, `supervisor_agent` gửi trả bản `critique` yêu cầu Writer hiệu chỉnh, hoặc chỉ đạo Finder Agent tìm kiếm thêm số liệu.
*   **Bão hòa thông tin (Insights Saturated)**: Vòng lặp chỉ kết thúc khi `supervisor_agent` xác nhận không còn điểm mâu thuẫn mới, toàn bộ phát hiện đều có trích dẫn nguồn hợp lệ và kích hoạt lệnh thoát `[INSIGHTS_SATURATED]`.

---

## 💾 3. State Persistence & Pre-Phase `/goal` Trigger

Để bảo toàn độ chính xác của suy luận toán kinh tế và tránh cạn kiệt giới hạn token:

1.  **Lưu trạng thái từng pha**: Cuối mỗi Pha (Phase), `reporting_agent` phải cập nhật trạng thái vào hệ thống Research 3-Doc:
    *   Cập nhật ma trận tóm tắt cấp cao trong `MASTER_RESEARCH_BRIEF.md`.
    *   Ghi nhật ký phiên và cập nhật trạng thái Sprint trong `RESEARCH_DESIGN.md`.
    *   Lưu báo cáo chi tiết Sprint trong thư mục dữ liệu nghiên cứu (Obsidian Vault).
    *   Thực hiện Git commit checkpoint.
2.  **Kích hoạt `/goal` trước mỗi Pha (Pre-Phase Trigger)**:
    *   **BẮT BUỘC**: User phải sử dụng lệnh `/goal` **trước khi bắt đầu mỗi Pha**.
    *   Cuối mỗi Pha X, Agent điều phối sẽ lưu trạng thái, thực hiện commit và in ra chỉ dẫn cụ thể cho Pha tiếp theo dưới dạng:
        > *"Pha X đã hoàn tất và được lưu trữ. Vui lòng chạy lệnh sau để tiếp tục Pha X+1: `/goal [chỉ dẫn cụ thể cho Pha X+1]`"*
    *   Quy định này đảm bảo Agent khởi động phiên làm việc mới với ngữ cảnh cô đọng, dọn sạch bộ nhớ đệm và tập trung toàn bộ quota để hoàn thành trọn vẹn pha tiếp theo mà không bị quá tải.

---

## 🔍 4. Project-Specific Research Protocol & Rules (Quy trình & Quy tắc dự án)

*   **BẮT BUỘC**: Khi thực hiện các hoạt động nghiên cứu chính sách thuộc dự án **Vietnam Tourism Policy Research** (nằm dưới thư mục `Projects/vietnam-tourism-policy-research/`), Agent bắt buộc phải đọc và tuân thủ nghiêm ngặt các tài liệu sau:
    - [RESEARCH_CONTEXT.md](file:///Users/keira/Documents/GitHub/Projects/vietnam-tourism-policy-research/RESEARCH_CONTEXT.md): Phương pháp luận FSPPM, quy tắc nghiên cứu, hướng dẫn lập trình phân tích (R language), quy tắc giao tiếp và an toàn thực thi.
    - [RESEARCH_DESIGN.md](file:///Users/keira/Documents/GitHub/Projects/vietnam-tourism-policy-research/RESEARCH_DESIGN.md): Lộ trình Sprint hiện hành, danh sách nhiệm vụ hoạt động và nhật ký phiên làm việc.
    - [MASTER_RESEARCH_BRIEF.md](file:///Users/keira/Documents/GitHub/Projects/vietnam-tourism-policy-research/MASTER_RESEARCH_BRIEF.md): Bản tổng hợp kết quả nghiên cứu cấp cao (cập nhật sau mỗi Sprint).

---

## 🏛️ 5. Quy chuẩn 3 Tài liệu Nghiên cứu (Research 3-Doc Rule)

Khi bắt đầu, đánh giá hoặc vận hành một dự án mang tính chất nghiên cứu khoa học hoặc nghiên cứu chính sách công (Research-oriented Projects) - thay vì dự án lập trình ứng dụng phần mềm (App-codebase Projects) - Agent bắt buộc phải thiết lập và duy trì hệ thống **Research 3-Doc Control System** gồm 3 tài liệu cốt lõi dưới đây tại thư mục gốc của dự án:

1.  **`RESEARCH_CONTEXT.md` (Ngữ cảnh & Phương pháp luận)**:
    *   **Định hình vấn đề (Problem Structuring)**: Định nghĩa rõ ràng vấn đề nghiên cứu và câu hỏi cốt lõi.
    *   **Khung phân tích & Triangulation (Framework & Triangulation)**: Khung đối sánh các biến số và nguồn đối chiếu thông tin khách quan (SAV, VCCI, GSO...).
    *   **Giao thức Phương pháp luận**: Quy chuẩn định tính/định lượng (Causal Inference, Process Tracing, Selection Bias) và công cụ hiển thị đồ thị (R language, ggplot2).
2.  **`RESEARCH_DESIGN.md` (Lộ trình & Nhật ký Tiến độ)**:
    *   **Lộ trình Sprints (Roadmap)**: Kế hoạch thực hiện và trạng thái của từng Sprint nghiên cứu.
    *   **Nhiệm vụ Hiện hành (Active Task List)**: Bảng checklist các việc cần làm trong phiên làm việc hiện tại.
    *   **Nhật ký Phiên (Session Logs)**: Các tóm tắt ngắn gọn ghi lại kết quả của từng phiên làm việc.
3.  **`MASTER_RESEARCH_BRIEF.md` (Bản Tổng hợp Kết quả - Briefing Book)**:
    *   **Ma trận Tổng hợp Cấp cao**: Các ma trận đối sánh, tổng hợp kết quả của các Sprints (tóm tắt cấp cao, chi tiết nằm ở báo cáo riêng của từng Sprint).
    *   **Đề xuất Các Phương án & Đánh đổi**: Các phương án chính sách đề xuất (Alternatives) và ma trận phân tích tiêu chí đánh đổi (Trade-offs).
    *   **Khuyến nghị Tổng hợp**: Đề xuất hành động khả thi và rõ ràng địa chỉ thực thi.

**Quy tắc bổ sung: Trang Báo cáo Sprint Chi tiết (Sprint Report Pages)**:

*   Mỗi Sprint/Giả thuyết nghiên cứu **bắt buộc** phải có một trang báo cáo riêng biệt (ví dụ: `sprint_2_1_report.md`) lưu trữ tại thư mục dữ liệu nghiên cứu chính (Obsidian Vault hoặc thư mục tương đương).
*   Trang Sprint chứa toàn bộ dữ liệu chi tiết, bảng so sánh đầy đủ, ngữ cảnh phân tích và trích dẫn nguồn đầy đủ mà `MASTER_RESEARCH_BRIEF.md` không thể chứa hết do giới hạn dung lượng.
*   `MASTER_RESEARCH_BRIEF.md` chỉ chứa ma trận tóm tắt cấp cao và **bắt buộc phải liên kết** đến trang báo cáo Sprint tương ứng bằng liên kết nội bộ (ví dụ: `[[sprint_2_1_report|Báo cáo Sprint 2.1]]`).


