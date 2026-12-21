# Day 20 – Bash Scripting Challenge: Log Analyzer and Report Generator

## Task

You are a system administrator responsible for managing a network of servers. Every day, a log file is generated on each server containing important system events and error messages. Your job is to analyze these log files, identify specific events, and generate a summary report.

---

## Challenge Tasks

### Task 1: Input and Validation
Your script should:
1. Accept the path to a log file as a command-line argument
2. Exit with a clear error message if no argument is provided
3. Exit with a clear error message if the file doesn't exist

[script](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Scripts/input_valid.sh)

![input validation image](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Images/input_validation_image.png)

---

### Task 2: Error Count
1. Count the total number of lines containing the keyword `ERROR` or `Failed`
2. Print the total error count to the console

[script](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Scripts/error_count.sh)

![error count image](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Images/error_count_image.png)

---

### Task 3: Critical Events
1. Search for lines containing the keyword `CRITICAL`
2. Print those lines along with their line number

Example output:
```
--- Critical Events ---
Line 84: 2025-07-29 10:15:23 CRITICAL Disk space below threshold
Line 217: 2025-07-29 14:32:01 CRITICAL Database connection lost
```

[script](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Scripts/critical.sh)

![critical events image](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Images/critical_image.png)

---

### Task 4: Top Error Messages
1. Extract all lines containing `ERROR`
2. Identify the **top 5 most common** error messages
3. Display them with their occurrence count, sorted in descending order

Example output:
```
--- Top 5 Error Messages ---
45 Connection timed out
32 File not found
28 Permission denied
15 Disk I/O error
9  Out of memory
```

[script](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Scripts/top_error.sh)

![top error image](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Images/top_error_image.png)

---

### Task 5: Summary Report
Generate a summary report to a text file named `log_report_<date>.txt` (e.g., `log_report_2026-02-11.txt`). The report should include:
1. Date of analysis
2. Log file name
3. Total lines processed
4. Total error count
5. Top 5 error messages with their occurrence count
6. List of critical events with line numbers

[script](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Scripts/log_analyzer_report.sh)

[Output](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Scripts/log_report_2026-12-21.txt)

![report image](https://github.com/NamanFakirde/90DaysOfDevOps/blob/main/2026/day-20/Images/summary_report.png)

---

### Task 6 (Optional): Archive Processed Logs
Add a feature to:
1. Create an `archive/` directory if it doesn't exist
2. Move the processed log file into `archive/` after analysis
3. Print a confirmation message

---

## What I learned

1. How to break a larger automation problem into smaller focused scripts.
2. The importance of defensive scripting — validating inputs and handling missing files before processing.
3. How to generate structured summary reports with dynamic filenames using date.
4. How to automate tasks like archiving analyzed logs to keep directories clean and organized.