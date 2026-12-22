# Bank Transfer Reporting System

**Oracle SQL Database Project**

**Author:** Murad Najiyev  
**Status:** 🚧 In Progress — Approximately 50% Completed  
**Database:** Oracle Database

## 📌 Layihə haqqında

Bank Transfer Reporting System bank köçürmələrinin idarə olunması, müştəri məlumatlarının saxlanılması, filiallar üzrə əməliyyatların izlənilməsi və müxtəlif valyutalar üzrə hesabatların hazırlanması məqsədilə yaradılan relational database layihəsidir.

Layihə Oracle Database və SQL istifadə edilərək hazırlanır. Əsas diqqət verilənlər bazasının layihələndirilməsinə, cədvəllər arasında əlaqələrin qurulmasına, məlumatların bütövlüyünün qorunmasına və SQL vasitəsilə analitik sorğuların yazılmasına yönəldilib.

Layihə hazırda inkişaf mərhələsindədir və təxminən 50%-i tamamlanıb.

## 🛠️ İstifadə olunan texnologiyalar

- Oracle Database
- Oracle SQL
- Oracle SQL Developer
- Git & GitHub

## 🗄️ Database Structure

Layihədə hazırda 5 əsas cədvəl yaradılıb.

| Cədvəl | Təyinatı |
|---|---|
| `CURRENCIES` | Dəstəklənən valyutalar haqqında məlumatlar |
| `BRANCHES` | Bank filiallarının məlumatları |
| `CUSTOMERS` | Fərdi və hüquqi müştərilərin məlumatları |
| `EXCHANGE_RATES` | Valyutaların AZN qarşılığında məzənnələri |
| `TRANSFERS` | Bank köçürmələrinin məlumatları |

### Cədvəllər arasındakı əlaqələr

- `CUSTOMERS` və `CURRENCIES` arasında xarici açar əlaqəsi mövcuddur.
- `EXCHANGE_RATES` cədvəli valyutalarla əlaqələndirilib.
- `TRANSFERS` cədvəli müştərilər, filiallar və valyutalarla əlaqələndirilib.
- Primary Key və Foreign Key məhdudiyyətləri vasitəsilə referential integrity qorunur.

## ⚙️ Hazırda həyata keçirilən funksionallıqlar

### 1. Database Design
- 5 relational table yaradılması.
- Primary Key və Foreign Key məhdudiyyətləri.
- UNIQUE və CHECK constraints.
- NOT NULL və DEFAULT constraints.
- Identity columns.
- Cədvəllər arasında əlaqələrin qurulması.

### 2. Sample Data
- 6 müxtəlif valyuta üzrə məlumatların daxil edilməsi.
- Bank filiallarının yaradılması.
- Fərdi və hüquqi müştərilərin əlavə edilməsi.
- Müxtəlif tarixlər üzrə valyuta məzənnələrinin saxlanılması.
- Müxtəlif statuslarda bank köçürmələrinin yaradılması.

### 3. SQL Queries and Reporting
- INNER JOIN vasitəsilə ümumi transfer hesabatı.
- GROUP BY və HAVING ilə filial və valyuta statistikası.
- COUNT, SUM və AVG aqreqat funksiyaları.
- CASE ifadəsi ilə transferlərin kateqoriyalara ayrılması.
- ORDER BY ilə nəticələrin sıralanması.

### 4. SQL Functions
- UPPER və SUBSTR mətn funksiyaları.
- TO_CHAR vasitəsilə tarix formatlaşdırılması.
- EXTRACT ilə il və ay məlumatlarının əldə edilməsi.
- ROUND funksiyası.
- Tarix və rəqəm funksiyalarından istifadə.

### 5. Set Operators
- UNION ALL
- INTERSECT
- MINUS

Bu operatorlar vasitəsilə fərqli sorğuların nəticələri birləşdirilir və müqayisə olunur.

### 6. Subqueries and EXISTS
- Subquery vasitəsilə orta transfer məbləğindən yüksək əməliyyatların tapılması.
- EXISTS vasitəsilə tamamlanmış transferi olan müştərilərin müəyyən edilməsi.

### 7. Views
- `VW_TRANSFER_DETAILS` adlı View yaradılması.
- Bir neçə cədvəldən məlumatların birləşdirilməsi.
- View üzərindən hesabat sorğularının aparılması.

### 8. Indexing and Execution Plan
- `IDX_TRANSFERS_CUSTOMER`
- `IDX_TRANSFERS_DATE`
- `IDX_TRANSFERS_CUSTOMER_DATE`

İndekslərin yaradılması və `EXPLAIN PLAN` vasitəsilə sorğuların icra planının analiz edilməsi.

`DBMS_XPLAN.DISPLAY` istifadə edilərək execution plan nəticələrinin əldə edilməsi.

## 📊 Layihənin hesabat imkanları

Layihə vasitəsilə aşağıdakı hesabatları hazırlamaq mümkündür:

- Tamamlanmış bank köçürmələrinin siyahısı.
- Müştərilər üzrə transfer məlumatları.
- Filiallar üzrə transfer statistikası.
- Valyutalar üzrə əməliyyatların analizi.
- Transferlərin statuslara görə təhlili.
- Orta transfer məbləğindən yüksək əməliyyatların müəyyən edilməsi.

## 🚀 Növbəti mərhələlər

Layihənin gələcək inkişaf mərhələlərində aşağıdakı funksionallıqların əlavə edilməsi planlaşdırılır:

- CTE və daha mürəkkəb subquery-lər.
- Window Functions (ROW_NUMBER, RANK, DENSE_RANK, SUM OVER).
- Running Total və analitik hesabatlar.
- Currency Conversion — transferlərin AZN-ə çevrilməsi.
- Materialized Views.
- Stored Procedures və Functions.
- Database Triggers.
- MERGE əməliyyatı.
- Index Rebuild və digər optimallaşdırma üsulları.
- Execution Plan analizi və query performance optimization.

## 🎯 Layihənin məqsədi

Bu layihənin əsas məqsədi Oracle SQL biliklərini praktiki şəkildə tətbiq etmək, relational database dizaynı, SQL sorğuları, məlumatların analizi və verilənlər bazasının optimallaşdırılması sahəsində təcrübə qazanmaqdır.

Layihə real bank əməliyyatlarına bənzər ssenari əsasında hazırlanır və SQL-in həm məlumatların idarə olunması, həm də hesabatların hazırlanmasında istifadəsini nümayiş etdirir.

---

**Author:** Murad Najiyev  
**Project:** Bank Transfer Reporting System  
**Technology:** Oracle SQL  
**Status:** In Progress 🚧
