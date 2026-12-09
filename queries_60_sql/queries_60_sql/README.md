# SQL сұраныстары — Real Estate Management System

Бұл бума PostgreSQL / pgAdmin 4 ортасына арналған 6 SQL файлынан тұрады.
Әр файлда 10 тапсырма, барлығы 60 сұраныс берілген.

## Файлдар
1. `01_basic_queries.sql` — негізгі SELECT сұраныстары.
2. `02_filtering.sql` — WHERE, IN, BETWEEN, LIKE және NULL арқылы сүзу.
3. `03_aggregation.sql` — COUNT, SUM, AVG, MIN, MAX, GROUP BY және HAVING.
4. `04_joins.sql` — INNER JOIN, LEFT JOIN, RIGHT JOIN және FULL OUTER JOIN.
5. `05_case_update_delete.sql` — CASE, COALESCE, UPDATE және DELETE.
6. `06_business_analysis.sql` — жылжымайтын мүлік бизнесіне арналған талдау.

## Орындау реті
Алдымен негізгі деректер базасының `CREATE TABLE` және `INSERT INTO` кодтарын орындаңыз.
Содан кейін осы бумадағы файлдарды pgAdmin 4 Query Tool терезесінде бір-бірлеп ашып орындауға болады.
Әр файлдың ішінде тапсырмалар 1-ден 10-ға дейін нөмірленген.

## Ескерту
`05_case_update_delete.sql` файлындағы UPDATE және DELETE мысалдары транзакция ішінде орындалып, `ROLLBACK` арқылы кері қайтарылады. Сондықтан тексеру кезінде бастапқы деректер сақталады.
Сұраныстар бастапқы берілген 15 кестенің атаулары мен бағандарына сәйкестендірілген.
