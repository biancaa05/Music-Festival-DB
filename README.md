# 🎸 Fusic Festival - Database Design & Management

This repository contains the full database architecture for **Fusic Festival**, a music festival management system. The project focuses on relational data modeling, complex SQL queries, and optimizing data integrity for large-scale events.

## 📊 Project Scope

The goal of this project is to manage the complex ecosystem of a music festival, including:
* **Participants & Ticketing:** Tracking customers, ticket types, and purchases.
* **Line-up & Logistics:** Managing artists, performance schedules (stages/times), and equipment.
* **Operations:** Staff management, work schedules, and budget decontainment.
* **Security:** Access validation through a simulated RFID system.

---

## 🏗️ Database Architecture

The system is built on a relational model with over 10 interconnected tables, ensuring third normal form (3NF) compliance where applicable.



### Key Features:
* **Relational Integrity:** Extensive use of Foreign Keys and `ON DELETE CASCADE` constraints to maintain data consistency.
* **Complex Views:** * `View_Public_Staff`: For administrative management of departments.
    * `View_Statistici_Staff_Spectacole`: A complex view for performance reports and feedback averaging.
* **Advanced Queries:** Implementation of joins, subqueries, and grouping for real-time analytics.

---

## 📂 Repository Content

* 📄 **`festival_bd.sql`**: The core script containing the `CREATE`, `INSERT`, and `VIEW` statements.
* 📂 **`Documents/`**:
    * `Documentatie_SQL.docx`: Technical documentation regarding the relational model and normalization.
    * `Documentatie_Frontend_Backend.docx`: Theoretical approach to the system's interface and logic.

---

## 🚀 How to use

1. **Prerequisites:** - Install **MySQL Server** or a tool like **XAMPP/phpMyAdmin**.
2. **Setup:**
   - Create a new database: `CREATE DATABASE festival_bd;`.
   - Run the script: `SOURCE festival_bd.sql;` (or import via phpMyAdmin).
3. **Explore:**
   - Test the pre-defined views to see the statistics:
     ```sql
     SELECT * FROM View_Statistici_Staff_Spectacole;
     ```

---

## 👩‍💻 Author
**Turcu Bianca-Florentina** *Computer Science & IT Student - University of Bucharest*

---
