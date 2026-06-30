---
name: scribd-downloader
description: Download Scribd documents as PDF for free using headless Chrome automation.
risk: safe
date_added: "2026-06-19"
---

# `scribd-downloader`

## Overview
This skill automates downloading a Scribd document as a PDF using a headless Chrome browser and Selenium via a local virtual environment Python script. It scrolls through pages to resolve lazy loading, removes print-inhibiting overlays, and exports the result as a vector PDF.

## When to Use
- When the user provides a Scribd document URL and asks to download, fetch, save, or convert it to a PDF.
- When you need to retrieve document content from a Scribd URL for reference.

## Workflow

1.  **Validate URL**:
    Verify the user-provided URL is a valid Scribd document link containing `/document/` or `/doc/` (or a raw Scribd ID).

2.  **Execute Downloader via Virtual Environment**:
    Execute the Python script using its self-contained virtual environment python interpreter, or run the `./scribd-download` wrapper script in the workspace root:
    ```bash
    ./scribd-download "<scribd_url>" "[optional_output_path]"
    ```
    *Example:*
    ```bash
    ./scribd-download "https://www.scribd.com/document/903361807/WorkdaySimpleIntegrations-EIB-31v2" "scratch/workday.pdf"
    ```

3.  **Confirm and Link File**:
    Provide the user with a clickable markdown link to the downloaded PDF file.

## Output Expectations
- Console output indicating start, page load counts, overlay removals, and successful PDF saving.
- Clickable file path link to the resulting PDF (e.g. `[workday.pdf](file:///Users/keira/Documents/GitHub/scratch/workday.pdf)`).
