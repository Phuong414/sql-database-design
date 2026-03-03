# 🗄️ University Enrollment System — SQL Database Design & Programming

**Course:** COMP2350 — Database Systems | Macquarie University  
**Type:** Individual Assignment  
**Grade: 90/100 (High Distinction)**  
**Database:** MySQL

---

## 📌 Project Overview

Designed and implemented a relational database system for a university student enrollment platform. The project covered the full database development lifecycle — from schema design to advanced stored procedures, triggers, and functions — enforcing real-world business rules around student registration, fee management, and academic penalties.

---

## 🏗️ Database Schema

Five core tables with enforced referential integrity:

| Table | Purpose |
|---|---|
| `Student` | Student records and enrollment status |
| `Unit` | Course catalogue (standard and advanced units) |
| `Registration` | Student-unit enrollment with drop tracking |
| `UnitGrade` | Academic results per student per semester |
| `Fee` | Fee ledger with paid/unpaid status tracking |

---

## ⚙️ Key Features Implemented

### Task 1 — Schema Design & Data Population
- Designed normalized relational schema with primary and foreign key constraints
- Populated database with realistic test data across 20 students and multiple semesters

### Task 2 — Stored Function: `Calculate_Total_Outstanding_Balance`
- Calculates total unpaid fees for any given student
- Handles multiple fee types: tuition, late enrollment, and drop penalties
- Tested against 5 edge case scenarios (zero balance, mixed paid/unpaid, late fees only)

### Task 3 — Stored Procedure: `register_unit`
- Enforces business rules before allowing unit registration:
  - **BR2:** Blocks registration if student has outstanding balance from a prior semester
  - **BR6:** Blocks advanced unit registration if student has failed more than 2 units
- Returns clear error messages for each violation

### Task 4 — Trigger: Drop Penalty Auto-Calculation
- Fires automatically **after** a student drops a unit post-deadline
- Dynamically applies penalty based on unit type:
  - Advanced unit → **$600 penalty**
  - Standard unit → **$400 penalty**
- Updates student balance using `OLD`/`NEW` keyword logic
- Raises `SIGNAL SQLSTATE '45000'` errors for missing student records or failed updates

### Task 5 — Comprehensive Test Suite
- 8 test scenarios covering all business rule edge cases
- Verified correct outputs for balance calculations, registration blocks, and trigger firing

---

## 🧪 Sample Test Results

```
-- Student with no outstanding balance
CALL Calculate_Total_Outstanding_Balance(10006) → 0.00 ✅

-- Student with unpaid tuition
CALL Calculate_Total_Outstanding_Balance(10003) → 15000.00 ✅

-- Student with tuition + drop penalty
CALL Calculate_Total_Outstanding_Balance(10022) → 7500.00 ✅

-- Registration blocked: outstanding balance (BR2)
CALL register_unit(10011, 'IT401', ...) → Error: Cannot register, outstanding balance ✅

-- Registration blocked: 2+ failed units (BR6)
CALL register_unit(10022, 'IT405', ...) → Error: Cannot register for advanced unit ✅
```

---

## 🛠️ Skills Demonstrated

- Relational database design (normalization, constraints, referential integrity)
- MySQL stored procedures and functions
- Trigger design with conditional logic and error handling
- Business rule enforcement through database-layer programming
- Test case design and validation

---

## 📁 Files

| File | Description |
|---|---|
| `assignment3.sql` | Full SQL script — schema, data, procedures, trigger, test cases |
| `submission.pdf` | Written explanation of design decisions and test results |
