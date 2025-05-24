/*****PARTIE 2****/

/**CHARGEMENT DE LA BASE JO_2024**/

/**Insertion pour la table TYPESITE**/
INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('1','Centre aquatique');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('2','Espace urbain emblématique');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('3','Salle intérieure');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('4','Site naturel/plein air');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('5','Stade');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('6','Vélodrome');

/**Insertion pour la table PANIER**/

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('1','Préliminaires/Séries');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('2','Qualifications');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('3','Demi-finales');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('4','Finales');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('5','Eliminatoires');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('6','Repêchage');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('7','Match pour le bronze');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('8','Entraînements');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('9','Match de classement');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('10','Inclassables');


/**Insertion pour la table DEPARTEMENT**/

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('06','Alpes-Maritimes');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('13','Bouches-du-Rhône');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('33','Gironde');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('36','Indre');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('42','Loire');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('44','Loire-Atlantique');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('59','Nord');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('69','Rhône');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('75','Paris');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('77','Seine-et-Marne');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('78','Yvellines');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('92','Hauts-de-Seine');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('93','Seine-Saint-Denis');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('987','Nouvelle-Calédonie');

COMMIT;

/**Insertion pour la table DISCIPLINE**/
INSERT INTO DISCIPLINE (cddiscip, LIBDISCIPFR,LIBDISCIPAN)
SELECT *
FROM JO2024.DISCIPLINE_IMPORT
WHERE libdiscipan IS NOT NULL;

/**Insertion pour la table ATHLETE**/
ALTER TABLE ATHLETE ADD ( 
cdDiscip CHAR(4)
);

ALTER TABLE ATHLETE ADD (
ADD CONSTRAINT fk_cdDiscip FOREIGN KEY (cdDiscip)
REFERENCES DISCIPLINE (CDDISCIP)
);

UPDATE TABLE ATHLETE 
SET cdDiscip = (SELECT CDDISCIP FROM JO2024.ATHLETE_IMPORT WHERE CDDISSCIP IS NOT NULL);



/**Insertion table EPREUVE**/
INSERT INTO EPREUVE (
    CDSITE, NUMEPR, CDPANIER, CDDISCIP,
    NOMEPR, PHASE, GENREEPR, TYPEEPR,
    DATEDEB, DATEFIN, TARIF, TARIFR
)
SELECT
    CDSITE, NUMEPR, CDPANIER, CDDISCIP,
    NOMEPR, PHASE, GENREEPR, TYPEEPR,
    DATEDEB, DATEFIN, TARIF, TARIFR
FROM JO2024.EPREUVE_IMPORT;


INSERT INTO PARTICIPATIONJO (NUMATH, CDSITE, NUMEPR)
SELECT DISTINCT p.NUMATH, p.CDSITE, p.NUMEPR
FROM JO2024.PARTICIPATION_IMPORT p
WHERE p.NUMATH IN (SELECT NUMATH FROM ATHLETE)
AND NOT EXISTS (
    SELECT 1 FROM PARTICIPATIONJO pj
    WHERE pj.NUMATH = p.NUMATH
      AND pj.CDSITE = p.CDSITE
      AND pj.NUMEPR = p.NUMEPR
);

