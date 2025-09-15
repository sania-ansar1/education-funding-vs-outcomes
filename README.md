# Education Funding vs Academic Outcomes

This project investigates the relationship between school funding and student outcomes across 1,000 schools in the United States. Using SQL for analysis and Excel for visualization, I explored whether higher funding per student leads to better test scores, lower dropout rates, and improved internet access.

---

## Project Motivation
Money is often assumed to be the key driver of student success. But does more funding really guarantee better results in the classroom?  
The central research question:  
- Does higher funding translate into stronger academic outcomes?

---

## Dataset
- Scope: 1,000 US schools  
- Columns used:
  - `funding_per_student_usd`
  - `avg_test_score_percent`
  - `dropout_rate_percent`
  - `internet_access_percent`

Dataset was validated for missing values, invalid ranges, and formatting issues before analysis.

---

## Process
1. **Data Cleaning and Validation**  
   - Checked for nulls, negative values, and out-of-range percentages.  
   - Confirmed dataset was ready without heavy preprocessing.

2. **SQL Analysis**  
   - Calculated descriptive statistics (AVG, MIN, MAX) for each variable.  
   - Grouped schools into quartiles by funding using `NTILE(4)`.  
   - Compared average scores, dropout rates, and internet access across quartiles.  

   Full SQL script: [funds vs academic outcomes analysis.sql](https://github.com/user-attachments/files/22349208/funds.vs.academic.outcomes.analysis.sql)

3. **Excel Visualization**  
   - Built dashboard including:  
     - Quartile comparison charts  
     - Dropout vs. test score plots  
     - Summary statistics cards  

   Dashboard file: [excel dashboard.xlsx](https://github.com/user-attachments/files/22349214/excel.dashboard.xlsx)

4. **Documentation**  
   - Findings and interpretations compiled into a written report.  
   Report: [report.pdf](https://github.com/user-attachments/files/22349217/report.pdf)

---

## Findings
- Funding ranged from about $7,466 (Q1) to $22,760 (Q4), a threefold increase.  
- Test scores stayed nearly flat, around 70%, across quartiles.  
- Dropout rate declined only slightly, from 7.75% in Q1 to 7.47% in Q4.  
- Internet access levels remained nearly unchanged (74–75%).  

Interpretation: More money does not automatically guarantee better academic results. Resource allocation, teaching quality, community support, and systemic inequalities may play larger roles.

---

## Tools
- SQL (MySQL Workbench) – data analysis  
- Microsoft Excel – visualization  
- Google Docs – report writing  
- GitHub – version control and sharing  

---

## How to Use
1. Clone or download this repository.  
2. Review [funds vs academic outcomes analysis.sql](https://github.com/user-attachments/files/22349228/funds.vs.academic.outcomes.analysis.sql) for SQL queries.  
3. Open [excel dashboard.xlsx](https://github.com/user-attachments/files/22349231/excel.dashboard.xlsx) for visualizations.  
4. Read [report.pdf](https://github.com/user-attachments/files/22349233/report.pdf) for the full interpretation.  

---

## Future Work
- Add factors such as teacher-student ratios and regional policies.  
- Use Python for advanced statistical analysis.  
- Explore machine learning models to predict performance from funding.  
