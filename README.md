# BIT-Open-Hiring-Domain-2-Amazon-HackOn

Week 1 repository for **BIT Open Hiring Challenges** (**Domain 2 – Software Development & Cloud Technologies**).

- **Student Name:** SURENDHAR S  
- **Register Number:** 7376251CS437  
- **Department / Year:** Computer Science and Engineering (CSE) / II Year  
- **Institution:** Bannari Amman Institute of Technology (BIT), Sathyamangalam  
- **Registered Challenge:** Amazon HackOn *(Organizer: Amazon | Catalogue Ref: Challenge #39 – HackOn With Amazon)*  
- **Mandatory Week 1 Task:** Create GitHub repository and record baseline results  

---

## Repository Structure

```text
DOMAIN_2_AMAZON_HACKON/
├── baseline/
│   ├── amazon_baseline_assessment.js   # 12-question Programming & Logic diagnostic (Node.js)
│   ├── amazon_baseline_record.md       # Baseline assessment & verification record
│   └── amazon_baseline_record.json     # Structured machine-readable baseline summary
├── source_code/
│   ├── day2_toolchain_verify.ps1       # IDE, GCC/G++, Node.js & Git probe
│   ├── day3_datatypes_io.c             # C11 primitive sizes, casting & formatted I/O
│   ├── ex01_leap_year_validator.c      # Exercise 1: Gregorian leap-year validator
│   ├── ex02_grade_evaluator.c          # Exercise 2: Score range & grade classifier
│   ├── ex03_factorial_calculator.c     # Exercise 3: 64-bit iterative factorial with guard
│   ├── ex04_fibonacci_series.c         # Exercise 4: Iterative Fibonacci generator
│   ├── ex05_prime_and_digit_sum.c      # Exercise 5: O(sqrt(n)) primality + digit sum
│   └── compile_and_test.ps1            # Compiles with -Wall -Wextra -std=c11 & runs 19 tests
├── evidence/                           # Raw terminal logs & captured PNG screenshots
├── report/
│   └── Domain_2_Amazon_HackOn_Week_1_Report.pdf
└── README.md
```

---

## Verified Toolchain & Test Status (27-12-2026)

| Item | Status | Observed Verification |
|---|---|---|
| VS Code & Code::Blocks | Verified | `VS Code 1.147.0` (`x64`) + `Code::Blocks` installed |
| C / C++ Compilers | Verified | `gcc 6.3.0` & `g++ 6.3.0` (`MinGW.org GCC-6.3.0-1`) |
| Node.js Runtime | Verified | `v25.8.0` |
| Git CLI | Verified | `git version 2.53.0.windows.1` (`user.name = surendhar-sura`) |
| Day 3 & Day 4 C11 Suite | Verified (`19/19 PASS`) | 6 `.c` programs compiled (`0` errors) and verified |
| Day 1 Personal MCQ Attempt | **COMPLETED (`12/12`, `100%`)** | Recorded via Chrome Assessment Portal (`2026-12-27 16:46:28`, duration `01:48`) in `baseline/amazon_personal_attempt.json` |
| GitHub Remote Push | **PUBLISHED & VERIFIED** | Pushed to `https://github.com/surendhar-sura/BIT-Open-Hiring-Domain-2-Amazon-HackOn` (`main`) |

---

## How to Build & Run Locally

```powershell
# 1. Verify IDE, compilers, Node.js, and Git
powershell -ExecutionPolicy Bypass -File source_code/day2_toolchain_verify.ps1

# 2. Compile all C11 programs and run 19 automated tests
powershell -ExecutionPolicy Bypass -File source_code/compile_and_test.ps1

# 3. Validate & take the Day 1 baseline diagnostic quiz
node baseline/amazon_baseline_assessment.js --validate-bank
node baseline/amazon_baseline_assessment.js
```

## GitHub Repository URL

- `https://github.com/surendhar-sura/BIT-Open-Hiring-Domain-2-Amazon-HackOn` (`main` branch pushed & verified)
