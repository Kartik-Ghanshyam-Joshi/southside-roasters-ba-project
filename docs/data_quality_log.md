# Data quality log: customers\_raw.csv

|#|Issue|Rows affected|How I found it|What I did|Why|
|-|-|-|-|-|-|
|1|Test account in customer list||Filter on name|Removed|Not a real customer|
|2|Mixed date formats (yyyy-mm-dd and dd/mm/yyyy)|279|spotted in power querry,|||
|3|State written inconsistently|1 row, F row|Filter and observation||Inconsistent" is the usual data-quality term; "uneven" sounds like a physical surface|
|4|Missing Suburb|47|Filter on blanks using count blanck|filled with unknown|Suburb can't be inferred from other fields; "Unknown" keeps the rows and makes the gap visible in reports|
|5||||||
|6||||||

**Rows before:** 1,751 | **Rows after:**

**Recommendation to stop this happening again:**

