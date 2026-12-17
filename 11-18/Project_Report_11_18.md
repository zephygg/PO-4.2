# Final Practical Project №11–18
## University Data Analytics: Data Processing, Analysis and Visualization

### 1. Group Format & Team Responsibilities
- **Student 1 — Data Analyst:** Python & Pandas data ingestion, statistical indicators, low-performance detection, group comparisons, and analytical conclusions (*Stages 1–2*).
- **Student 2 — Data Visualization Specialist:** Matplotlib visual charts, composite KPI dashboard (`University_Dashboard.png`), and native interactive Excel dashboard (`University_Dashboard_Excel.xlsx`) (*Stage 3*).
- **Student 3 — Data Processing Specialist:** ETL data cleaning & SQLite database loading, Real-Time stream update simulation, Scikit-learn Random Forest classification, and PII anonymization/security (*Stages 4–7*).

---

### 2. Summary of Completed Stages (Topics №11–18)

| Stage | Topic | Key Results & Artifacts |
|---|---|---|
| **Stage 1** | Topic №11 — Python & Pandas | Loaded 9-sheet `University_Database.xlsx` (`Students`: 45×8, `Grades`: 60×5, `Groups`: 15×5, `Subjects`: 15×5, `Exams`: 20×8) into Pandas DataFrames in `University_Data_Analytics_11_18.ipynb`. |
| **Stage 2** | Topic №12 — Data Analysis | **45 students** (3 per group; 43 active, 2 inactive); **mean grade = 75.65** (median **74.0**, max **100**, min **38**, pass rate **95.0%**). Identified **9 low exam scores (<60)** including 3 failing `F` scores (`1041` = 38, `1007` = 42, `1023` = 47). Top groups: `ENV-23` (86.33), `PHYS-22` (83.33), `MECH-22` (83.17). Lowest groups: `EE-21` (64.67), `LAW-23` (64.67). |
| **Stage 3** | Topic №13 — Visualization & Dashboard | Created 3 core charts + 2 advanced Stage 5/6 charts in `charts/`, unified Python KPI dashboard (`University_Dashboard.png`), and native Excel dashboard (`University_Dashboard_Excel.xlsx`). |
| **Stage 4** | Topic №14 — ETL Process | Extracted raw data & staging anomalies; trimmed trailing spaces (`"Ayan "` → `"Ayan"`), standardized mixed date `"14.10.2003"` → `"2003-10-14"`, corrected `"IS21"` → `"IS-21"` via `Groups` FK, formatted phones, removed duplicate student `1007` (46 → 45 rows), derived 4.0 GPA & performance tiers, and loaded into `University_Database_Processed.xlsx` and `University_Analytics.db` without overwriting `University_Database.xlsx`. |
| **Stage 5** | Topic №15 — Real-Time Data Simulation | Simulated arrival of **6 new students** (`1046–1051`) and **8 new exam scores** (`61–68`). Total students increased **45 → 51**, grade records **60 → 68**, university mean score rose **75.65 → 76.47 (+0.82)**, `EE-21` jumped **+7.73 pts**, `LAW-23` rose **+5.83 pts**, and `IS-21` triggered a new low-score alert (`45/F`). |
| **Stage 6** | Topic №16 — AI & Machine Learning | Trained a Scikit-learn `RandomForestClassifier` on a clearly labeled **Prepared Educational Performance Dataset (N = 240)** using `attendance_pct`, `study_hours_weekly`, `homework_pct`, and `previous_grade` to classify `High` (≥85), `Medium` (65–84), and `Low` (<65) tiers — achieving **93.33% test accuracy** (top predictors: Previous Grade 52.5%, Weekly Study Hours 23.5%). |
| **Stage 7** | Topic №17 — Data Security & Privacy | Created `University_Database_Anonymized.xlsx`: deleted student/teacher names, replaced `student_id` with salted SHA-256 pseudonymous tokens (`STU-XXXXXXXX`), masked phones (`+7 (***) ***-**-**`) and email usernames (`***@student.university.edu`), generalized `birth_date` to `birth_year` and `age_group`, and documented 3 institutional data protection controls (RBAC, AES-256/TLS encryption, data masking & audit logging). |
| **Stage 8** | Topic №18 — Final Presentation | Built a 12-slide defense deck (`University_Data_Analytics_Presentation.pptx`) covering team roles, objectives, dataset schema, Python/Pandas code, analysis KPIs, embedded charts & dashboard, ETL architecture, real-time comparison, ML confusion matrix, security measures, and final conclusions. |

---

### 3. Deliverables Checklist in `11-18/`
1. `University_Database.xlsx` — Original preserved university database.
2. `University_Database_Processed.xlsx` — Cleaned, transformed, real-time updated & ML multi-sheet workbook.
3. `University_Database_Anonymized.xlsx` — Anonymized dataset & privacy classification sheet.
4. `University_Data_Analytics_11_18.ipynb` — Google Colab Python notebook with all 7 code stages and pre-computed outputs.
5. `University_Dashboard.png` & `University_Dashboard_Excel.xlsx` — Python visual dashboard & interactive Excel dashboard.
6. `University_Analytics.db` & `University_Analytics_ETL.sql` — SQLite database and SQL dump script with analytical view `vw_Group_KPIs`.
7. `University_Data_Analytics_Presentation.pptx` — 12-slide PowerPoint presentation for final defense.
8. `charts/` — Individual high-resolution PNG charts (`01_students_per_group.png` through `05_ml_results.png`).
