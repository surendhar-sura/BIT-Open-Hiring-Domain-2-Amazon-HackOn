# Domain 2 – Baseline Assessment & Verification Record

- **Student Name:** SURENDHAR S
- **Register Number:** 7376251CS437
- **Department / Year:** Computer Science and Engineering (CSE) / II Year
- **Domain:** Domain 2 – Software Development & Cloud Technologies
- **Registered Challenge:** Amazon HackOn *(Catalogue Ref: Challenge #39 – HackOn With Amazon, Organizer: Amazon)*
- **Mandatory Week 1 Task:** Create GitHub repository and record baseline results
- **Verification Timestamp:** 2026-12-27 15:46:33 IST

---

## 1. Day 1 – Personal Programming & Logic Baseline Assessment

| Assessment Component | Question Count | Coverage | Status |
|---|---|---|---|
| Programming Knowledge | 6 | Integer division, `=` vs `==`, primality complexity $O(\sqrt{n})$, infinite loops, 64-bit integer overflow (`20!`), Git commit | `PENDING STUDENT ACTION` (Script ready & validated) |
| Logical Reasoning | 6 | Gregorian leap-year rules (`1900`), loop accumulator trace, boolean guard logic, Fibonacci sequence, `do-while`, digit sum dry-run | `PENDING STUDENT ACTION` (Script ready & validated) |
| **Total Diagnostic Bank** | **12** | **Validated via `node baseline/amazon_baseline_assessment.js --validate-bank`** | **`12 / 12` Questions Validated; Student Score Pending** |

> **Why Personal Score Is Pending:** An unassisted baseline score must reflect the student's genuine attempt (`SURENDHAR S`). Run locally to record your real score:
> ```powershell
> node baseline/amazon_baseline_assessment.js
> ```

---

## 2. Verified Practical & Toolchain Baseline Results (Executed Locally)

| Check / Benchmark | Tool / Script | Actual Observed Result | Status |
|---|---|---|---|
| IDE Verification | `code --version`, Code::Blocks | VS Code `1.147.0` (`x64`), Code::Blocks installed | `COMPLETED & VERIFIED` |
| C / C++ Compiler Toolchain | `gcc --version`, `g++ --version` | `MinGW.org GCC-6.3.0-1` (`6.3.0`) | `COMPLETED & VERIFIED` |
| JavaScript Runtime | `node -v` | `v25.8.0` | `COMPLETED & VERIFIED` |
| Git CLI & Config | `git --version`, `git config` | `git version 2.53.0.windows.1` (`user=surendhar-sura`) | `COMPLETED & VERIFIED` |
| Day 3 C11 Data Types & I/O | `day3_datatypes_io.exe --demo` | Verified `sizeof` (`int=4, double=8, char=1, long long=8`), integer div `2`, float cast `100.00%` | `COMPLETED & VERIFIED (1/1 PASS)` |
| Day 4 Five C11 Exercises | `compile_and_test.ps1` | Compiled 6 `.c` files (`-Wall -Wextra -std=c11`) with 0 errors; 18/18 exercise cases pass | `COMPLETED & VERIFIED (19/19 PASS)` |
| Question Bank Integrity | `amazon_baseline_assessment.js --validate-bank` | Schema & answer-key integrity verified | `COMPLETED & VERIFIED (12/12 VALID)` |

---

## 3. Identified Improvement Areas (Week 1 Baseline Reflection)

1. **Integer Overflow & Type Selection:** Remember that `20!` requires `unsigned long long` (64-bit) because signed 32-bit `int` overflows beyond `12!`.
2. **Century Leap-Year Precedence:** Always guard `% 100 != 0` alongside `% 4 == 0` unless `% 400 == 0` (so `1900` is rejected while `2000` is accepted).
3. **Zero-Warning Compilation Discipline:** Compiling with `-Wall -Wextra -std=c11` catches subtle sign mismatches, uninitialized variables, and format-specifier issues early.
