---
description: "Research & Evaluation Workflow for finding and auditing highly-rated, trusted Open-Source Alternatives on GitHub and opensourcealternative.to."
---

# Open Source Alternatives & GitHub Research Workflow (/research-oss)

Use this workflow whenever you have a software requirement or need to replace a paid commercial tool with a trusted, highly-rated, cost-effective Open Source Software (OSS) alternative.

## 🛠️ Execution Steps

### 1. Identify the Need / Target Tool
- Identify the target commercial tool (e.g. *HotLingo*, *Airtable*, *Slack*) or the raw technical capability needed (e.g. *In-memory OCR and cursor-based text translation*).
- **Define Hardware & Capabilities Baseline (Hardcoded Context)**:
  - **Hardware Baseline**: Apple Silicon Mac M2, 16GB RAM. The recommended tools must run perfectly and smoothly on this configuration (preferring native arm64 support).
  - **User Persona & Capabilities Baseline**: Non-IT background (needs simple "Click & Run" or native GUI installers like `.dmg`/`.pkg`, strongly dislikes terminal compiling or complex local builds), but possesses extensive **Digital Marketing & Business Analyst (BA) knowledge and experience** (which means the analysis must include ROI, value-proposition, cost-benefit analysis, ease of deployment, and clear market differentiation).

### 2. Multi-Source Technical Deep Search
Run targeted searches across specialized OSS indexes and developer communities:
- **OSS Directories**: Search `site:opensourcealternative.to` for direct curated competitors.
- **GitHub Search**: Use search operators to query GitHub repository descriptions and tags.
- **Tech Communities**: Search `site:news.ycombinator.com alternative [keyword]` (Hacker News) and `site:reddit.com/r/selfhosted [keyword] alternative` to find honest community feedback, developer comparisons, and hidden gems.

### 3. Apply the 70/30 Evaluation Rubric
Rate each candidate tool using a strict evaluation framework:

#### **A. Activity & Trust (70% Weight)**
- **Star & Fork Velocity**: High counts indicate a strong user base and community trust.
- **Commit Recency (MANDATORY)**: Check and explicitly document the exact **Latest Commit Date** for each tool. Avoid projects abandoned or inactive for > 6–12 months.
- **Issue Resolution rate**: Check the ratio of open to closed issues. Active maintainers should be actively triaging bugs and PRs.
- **Release Cadence**: Regular stable tag releases.

#### **B. Self-Hosting & Simplicity (30% Weight)**
- **Installation Complexity (Non-IT Friendliness)**: Tag the setup overhead clearly:
  - `Dễ`: Native desktop installer (e.g., `.dmg`, `.exe`), click-and-run, or a single standard `docker run` command.
  - `Trung bình`: Requires customizing a `docker-compose.yml` file, setting up basic env variables, or basic CLI execution.
  - `Khó`: Requires compilation from source, manual database provisioning, or complex Kubernetes cluster setup.
- **License & Costs**: Ensure a fully free/permissive open-source license (MIT, Apache 2.0, BSD) or clean copyleft (GPL). Highlight any "open-core" models with paid paywalls.
- **Resource Footprint**: Minimal memory and CPU consumption.

### 4. Create the Comparison Matrix
Compile findings into a structured Markdown comparison table. 

> [!IMPORTANT]
> - **Strict Citation Requirement**: Every key statement regarding pricing, features, limits, and compatibility **MUST include a direct clickable source citation (hyperlink to the exact webpage or documentation URL)**.
> - **Exact Phrasing in Quotes**: You **MUST use exact quoted text `""`** when representing any key features, pricing descriptions, terms of service, or warnings from the original product website or README to prevent inaccurate assumptions or hallucinations.
> - **Latest Commit Date** is a MANDATORY column.
> - The **Original Commercial/Paid Tool** (e.g. HotLingo) MUST be included as the baseline row (Row 1) in the Comparison Matrix to provide a clear benchmark.

| Name (Link) | Stars | Latest Commit Date | Setup Overhead (Dễ/TB/Khó) | Pros & Cons | License & Cost | Key Core Features |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `Paid Tool (Baseline)` | N/A | Proprietary | **Dễ** (App click-run) | + Đầy đủ hỗ trợ<br>- Đắt đỏ, đóng mã nguồn | Proprietary / Paid | Dịch text tại chỗ |
| `Tool A (OSS)` | `5.2K` | 2026-05-18 | **Dễ** (App click-run) | + Rất nhẹ<br>- Thiếu OCR | MIT / Free | Dịch text tại chỗ |
| `Tool B (OSS)` | `1.2K` | 2026-05-01 | **Trung bình** (Docker) | + Đầy đủ OCR<br>- Ăn RAM (>200MB) | GPL / Free | OCR + Dịch |

### 5. Declare the "Recommended Winner"
Provide a clear, definitive recommendation for the single best candidate tool, explaining **WHY** it fits the user's specific context, hardware, and savings goals.

### 6. Durable Storage
Automatically write the completed Comparison Matrix and Recommended Winner to `docs/research/[tên-nhu-cau].md` within the active project directory for future reference. Every claim in the output file must strictly respect the citation and exact quote rules.

> [!IMPORTANT]
> **English Language Requirement**: The exported analysis report **MUST be written entirely in English** to save context for other AI agents and preserve general technical readability across different workspaces.
