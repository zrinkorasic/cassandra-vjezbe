/* =========================================================
   ZAVRSNI ZADATAK — PLATFORMA ZA ONLINE TEČAJEVE
   ========================================================= */

/* =========================================================
   TABLICA: tecajevi
   Partition key: tecaj_id
   Omogućuje brz dohvat jednog tečaja po ID-u
   ========================================================= */

CREATE TABLE tecajevi (
    tecaj_id UUID PRIMARY KEY,
    naziv TEXT,
    instruktor TEXT,
    kategorija TEXT,
    cijena DECIMAL,
    trajanje_sati INT
);

/* =========================================================
   TABLICA: upisi
   Partition key: student_id
   Clustering column: tecaj_id

   Omogućuje:
   - brzi dohvat svih tečajeva jednog studenta
   - efikasan query po student_id
   ========================================================= */

CREATE TABLE upisi (
    student_id UUID,
    tecaj_id UUID,
    datum_upisa TIMESTAMP,
    napredak INT,
    status TEXT,
    PRIMARY KEY (student_id, tecaj_id)
);

/* =========================================================
   TABLICA: lekcije
   Partition key: tecaj_id
   Clustering column: redni_broj

   Omogućuje:
   - dohvat svih lekcija tečaja
   - sortiranje po rednom broju
   ========================================================= */

CREATE TABLE lekcije (
    tecaj_id UUID,
    redni_broj INT,
    naslov TEXT,
    trajanje_min INT,
    sadrzaj_url TEXT,
    PRIMARY KEY (tecaj_id, redni_broj)
) WITH CLUSTERING ORDER BY (redni_broj ASC);

/* =========================================================
   TEČAJEVI
   ========================================================= */

INSERT INTO tecajevi
(tecaj_id, naziv, instruktor, kategorija, cijena, trajanje_sati)
VALUES
(11111111-1111-1111-1111-111111111111,
'Java Programiranje',
'Ivan Horvat',
'programiranje',
199.99,
40);

INSERT INTO tecajevi
VALUES
(22222222-2222-2222-2222-222222222222,
'Python za početnike',
'Ana Marić',
'programiranje',
149.99,
35);

INSERT INTO tecajevi
VALUES
(33333333-3333-3333-3333-333333333333,
'UI/UX Dizajn',
'Marko Kovač',
'dizajn',
129.99,
25);

INSERT INTO tecajevi
VALUES
(44444444-4444-4444-4444-444444444444,
'Digitalni Marketing',
'Petra Barišić',
'marketing',
99.99,
20);

INSERT INTO tecajevi
VALUES
(55555555-5555-5555-5555-555555555555,
'SQL i Baze Podataka',
'Luka Perić',
'baze',
179.99,
30);

/* =========================================================
   UPISI — 10 zapisa
   ========================================================= */

INSERT INTO upisi VALUES
(aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa,
11111111-1111-1111-1111-111111111111,
toTimestamp(now()),
40,
'aktivan');

INSERT INTO upisi VALUES
(aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa,
22222222-2222-2222-2222-222222222222,
toTimestamp(now()),
70,
'aktivan');

INSERT INTO upisi VALUES
(aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa,
33333333-3333-3333-3333-333333333333,
toTimestamp(now()),
100,
'zavrsen');

INSERT INTO upisi VALUES
(bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb,
11111111-1111-1111-1111-111111111111,
toTimestamp(now()),
20,
'aktivan');

INSERT INTO upisi VALUES
(bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb,
44444444-4444-4444-4444-444444444444,
toTimestamp(now()),
80,
'aktivan');

INSERT INTO upisi VALUES
(bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb,
55555555-5555-5555-5555-555555555555,
toTimestamp(now()),
10,
'aktivan');

INSERT INTO upisi VALUES
(cccccccc-cccc-cccc-cccc-cccccccccccc,
22222222-2222-2222-2222-222222222222,
toTimestamp(now()),
60,
'aktivan');

INSERT INTO upisi VALUES
(cccccccc-cccc-cccc-cccc-cccccccccccc,
33333333-3333-3333-3333-333333333333,
toTimestamp(now()),
90,
'aktivan');

INSERT INTO upisi VALUES
(cccccccc-cccc-cccc-cccc-cccccccccccc,
44444444-4444-4444-4444-444444444444,
toTimestamp(now()),
15,
'aktivan');

INSERT INTO upisi VALUES
(cccccccc-cccc-cccc-cccc-cccccccccccc,
55555555-5555-5555-5555-555555555555,
toTimestamp(now()),
55,
'aktivan');

/* =========================================================
   LEKCIJE — 15 zapisa
   ========================================================= */

INSERT INTO lekcije VALUES
(11111111-1111-1111-1111-111111111111, 1,
'Uvod u Javu', 25, 'https://tecaj.hr/java1');

INSERT INTO lekcije VALUES
(11111111-1111-1111-1111-111111111111, 2,
'Varijable i tipovi', 35, 'https://tecaj.hr/java2');

INSERT INTO lekcije VALUES
(11111111-1111-1111-1111-111111111111, 3,
'Petlje', 40, 'https://tecaj.hr/java3');

INSERT INTO lekcije VALUES
(22222222-2222-2222-2222-222222222222, 1,
'Uvod u Python', 20, 'https://tecaj.hr/python1');

INSERT INTO lekcije VALUES
(22222222-2222-2222-2222-222222222222, 2,
'Liste i rječnici', 45, 'https://tecaj.hr/python2');

INSERT INTO lekcije VALUES
(22222222-2222-2222-2222-222222222222, 3,
'Funkcije', 30, 'https://tecaj.hr/python3');

INSERT INTO lekcije VALUES
(33333333-3333-3333-3333-333333333333, 1,
'Osnove dizajna', 25, 'https://tecaj.hr/ui1');

INSERT INTO lekcije VALUES
(33333333-3333-3333-3333-333333333333, 2,
'Wireframe', 30, 'https://tecaj.hr/ui2');

INSERT INTO lekcije VALUES
(33333333-3333-3333-3333-333333333333, 3,
'Figma alati', 35, 'https://tecaj.hr/ui3');

INSERT INTO lekcije VALUES
(44444444-4444-4444-4444-444444444444, 1,
'Uvod u marketing', 20, 'https://tecaj.hr/marketing1');

INSERT INTO lekcije VALUES
(44444444-4444-4444-4444-444444444444, 2,
'SEO osnove', 40, 'https://tecaj.hr/marketing2');

INSERT INTO lekcije VALUES
(44444444-4444-4444-4444-444444444444, 3,
'Google Ads', 45, 'https://tecaj.hr/marketing3');

INSERT INTO lekcije VALUES
(55555555-5555-5555-5555-555555555555, 1,
'Relacijske baze', 30, 'https://tecaj.hr/sql1');

INSERT INTO lekcije VALUES
(55555555-5555-5555-5555-555555555555, 2,
'SQL SELECT', 35, 'https://tecaj.hr/sql2');

INSERT INTO lekcije VALUES
(55555555-5555-5555-5555-555555555555, 3,
'JOIN i agregacije', 50, 'https://tecaj.hr/sql3');

/* =========================================================
   SELECT — sve lekcije tečaja
   ========================================================= */

SELECT *
FROM lekcije
WHERE tecaj_id = 11111111-1111-1111-1111-111111111111;

/* =========================================================
   SELECT — svi tečajevi studenta
   ========================================================= */

SELECT *
FROM upisi
WHERE student_id = aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa;

/* =========================================================
   UPDATE napretka
   ========================================================= */

UPDATE upisi
SET napredak = 85
WHERE student_id = aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa
AND tecaj_id = 22222222-2222-2222-2222-222222222222;

/* =========================================================
   TTL — probni pristup 7 dana
   ========================================================= */

INSERT INTO upisi
(student_id, tecaj_id, datum_upisa, napredak, status)
VALUES
(dddddddd-dddd-dddd-dddd-dddddddddddd,
11111111-1111-1111-1111-111111111111,
toTimestamp(now()),
0,
'trial')
USING TTL 604800;

/* =========================================================
   MATERIALIZED VIEW — po kategoriji
   ========================================================= */

CREATE MATERIALIZED VIEW tecajevi_po_kategoriji AS
SELECT *
FROM tecajevi
WHERE kategorija IS NOT NULL
  AND tecaj_id IS NOT NULL
PRIMARY KEY (kategorija, tecaj_id);

/* =========================================================
   QUERY preko MV
   ========================================================= */

SELECT *
FROM tecajevi_po_kategoriji
WHERE kategorija = 'programiranje';

/* =========================================================
   AGREGACIJE
   ========================================================= */

SELECT COUNT(*) AS broj_upisa
FROM upisi
WHERE student_id = aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa;

SELECT AVG(napredak) AS prosjecan_napredak
FROM upisi
WHERE student_id = aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa;