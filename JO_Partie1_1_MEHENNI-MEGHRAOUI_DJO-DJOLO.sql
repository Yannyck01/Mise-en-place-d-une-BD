


--------------------------------------------------PARTIE 1-----------------------------------------------------
--------2)
CREATE TABLE PERSONNE 
(
  NUMPERS INT NOT NULL 
, NOMPERS VARCHAR2(30) 
, PNOMPERS VARCHAR2(30) 
, DATENAIS DATE 
, VILLE VARCHAR2(50) 
, REGION VARCHAR2(55) 
, PAYS VARCHAR2(55) 
);


ALTER TABLE PERSONNE ADD CONSTRAINT pk_personne PRIMARY KEY (numpers
);
------3)
CREATE TABLE PAYS
(
  CDPAYS CHAR(3) 
, NOMFR VARCHAR2(55) 
, NOMANG VARCHAR2(55) 
, CAPITALE VARCHAR2(30) 
, CONTINENT VARCHAR2(30) 
, NATIONALITE VARCHAR2(30) 
);


ALTER TABLE PAYS ADD CONSTRAINT pk_pays PRIMARY KEY (cdpays);
------4)
-- a)

SELECT DISTINCT p.pays
FROM PERSONNE p
LEFT JOIN PAYS pa ON p.pays = pa.nomang
WHERE pa.nomang IS NULL
ORDER BY p.pays;

--b)

UPDATE PAYS
SET nomfr = SUBSTR(nomfr, 1, LENGTH(nomfr) - 1)
WHERE SUBSTR(nomfr, -1, 1) = ' ';

UPDATE PAYS
SET nomang = SUBSTR(nomang, 1, LENGTH(nomang) - 1)
WHERE SUBSTR(nomang, -1, 1) = ' ';


