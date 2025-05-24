/*==============================================================*/
/* Nom de SGBD :  ORACLE Version 11g                            */
/* Date de cr�ation :  07/05/2025 14:34:02                      */
/*==============================================================*/


drop table ACHAT cascade constraints;
drop table DEPARTEMENT cascade constraints;
drop table DISCIPLINE cascade constraints;
drop table EPREUVE cascade constraints;
drop table PANIER cascade constraints;
drop table SITE cascade constraints;
drop table TYPESITE cascade constraints;
DROP TABLE ATHLETE CASCADE CONSTRAINTS;
DROP TABLE PARTICIPATION CASCADE CONSTRAINTS;

/*==============================================================*/
/* Table : PANIER                                               */
/*==============================================================*/
create table PANIER 
(
   cdPanier             INTEGER              not null,
   libPanier            VARCHAR2(60)         not null,
   constraint PK_PANIER primary key (cdPanier)
);

/*==============================================================*/
/* Table : DISCIPLINE                                           */
/*==============================================================*/
create table DISCIPLINE 
(
   cdDiscip             CHAR(4)              not null,
   libDiscipFr          VARCHAR2(60)         not null,
   libDiscipAn          VARCHAR2(60),
   constraint PK_DISCIPLINE primary key (cdDiscip)
);

/*==============================================================*/
/* Table : DEPARTEMENT                                          */
/*==============================================================*/
create table DEPARTEMENT 
(
   cdDpt               CHAR(3)              not null,
   nomDpt               VARCHAR2(60)         not null,
   constraint PK_DEPARTEMENT primary key (cdDpt)
);

/*==============================================================*/
/* Table : TYPESITE                                             */
/*==============================================================*/
create table TYPESITE 
(
   numTpSite            INTEGER              not null,
   libTpSite            VARCHAR2(60)         not null,
   constraint PK_TYPESITE primary key (numTpSite)
);

/*==============================================================*/
/* Table : SITE                                                 */
/*==============================================================*/
create table SITE 
(
   cdSite               CHAR(3)              not null,
   numTpSite            INTEGER              not null,
   cdDpt                CHAR(3)              not null,
   nomSite              VARCHAR2(60)         not null,
   arrond               INTEGER             
      constraint CKC_ARROND_SITE check (arrond is null or (arrond between 1 and 20)),
   latitude             NUMBER(11,8)         not null,
   longitude            NUMBER(11,8)         not null,
   constraint PK_SITE primary key (cdSite),
   constraint FK_SITE_SE_SITUER_DEPARTEM foreign key (cdDpt)
         references DEPARTEMENT (cdDpt),
   constraint FK_SITE_APPARTENI_TYPESITE foreign key (numTpSite)
         references TYPESITE (numTpSite)
);

/*==============================================================*/
/* Table : EPREUVE                                              */
/*==============================================================*/
create table EPREUVE 
(
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   cdPanier             INTEGER              not null,
   cdDiscip             CHAR(4)              not null,
   nomEpr               VARCHAR2(50)         not null,
   phase                VARCHAR2(50)         not null,
   genreEpr             CHAR(1)              not null
      constraint CKC_GENREEPR_EPREUVE check (genreEpr in ('M','W','O','X')),
   typeEpr              CHAR(5)              not null
      constraint CKC_TYPEEPR_EPREUVE check (typeEpr in ('ATH','HATH','TEAM','HTEAM','COUP','HCOUP')),
   dateDeb              DATE                 not null,
   dateFin              DATE                 not null,
   tarif                NUMBER(6,2),
   tarifR               NUMBER(6,2),
   constraint PK_EPREUVE primary key (cdSite, numEpr),
   constraint FK_EPREUVE_CORRESPON_PANIER foreign key (cdPanier)
         references PANIER (cdPanier),
   constraint FK_EPREUVE_CONCERNER_DISCIPLI foreign key (cdDiscip)
         references DISCIPLINE (cdDiscip),
   constraint FK_EPREUVE_LI1_SITE foreign key (cdSite)
         references SITE (cdSite)
);

/*==============================================================*/
/* Table : ACHAT                                                */
/*==============================================================*/
create table ACHAT 
(
   numPers              INTEGER              not null,
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   dateAchat            DATE                 not null,
   nbBil                INTEGER              not null,
   nbBilTR              INTEGER,
   modeReglt            CHAR(3)             
      constraint CKC_MODEREGLT_ACHAT check (modeReglt is null or (modeReglt in ('CB','CHQ','ESP'))),
   constraint PK_ACHAT primary key (numPers, cdSite, numEpr, dateAchat),
   constraint FK_ACHAT_LI2_PERSONNE foreign key (numPers)
         references PERSONNE (numPers),
   constraint FK_ACHAT_LI3_EPREUVE foreign key (cdSite, numEpr)
         references EPREUVE (cdSite, numEpr)
);


/* ************************* AJOUTS ******************************* */

/*==============================================================*/
/* Table : ATHLETE                                              */
/*==============================================================*/
CREATE TABLE ATHLETE AS
SELECT 
    numero AS numAth,
    cdPays,
    cdNation AS cdnation,
    nom AS nomAth,
    prenom AS pnomAth,
    DECODE(genre, 'Female', 'F', 'Male', 'M') AS genreAth,
    birth_date AS dateNais
FROM JO2024.ATHLETE_IMPORT
WHERE cdNation IS NOT NULL AND cdPays IS NOT NULL;

ALTER TABLE ATHLETE ADD ( 
                         CONSTRAINT pk_Athletee PRIMARY KEY (numAth),
                         CONSTRAINT fk_cdNationn FOREIGN KEY (cdnation)
                                    REFERENCES PAYS (cdpays)
                                    ON DELETE SET NULL,
                         CONSTRAINT fk_cdpayss FOREIGN KEY (cdPays)
                                    REFERENCES PAYS (cdPays)
                                    ON DELETE SET NULL);

/*==============================================================*/
/* Table : PARTICIPATION                                        */
/*==============================================================*/
create table PARTICIPATION 
(
   numAth               INTEGER              not null,
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   constraint PK_PARTICIPATION primary key (cdSite, numAth, numEpr),
   constraint FK_PARTICIP_PARTICIPE_ATHLETE foreign key (numAth)
         references ATHLETE (numAth) ,
   constraint FK_PARTICIP_PARTICIPE_EPREUVE foreign key (cdSite, numEpr)
         references EPREUVE (cdSite, numEpr) 
);

/*****PARTIE 2****/

/**CHARGEMENT DE LA BASE JO_2024**/

/**Insertion pour la table TYPESITE**/
INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('1','Centre aquatique');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('2','Espace urbain embl�matique');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('3','Salle int�rieure');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('4','Site naturel/plein air');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('5','Stade');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('6','V�lodrome');

/**Insertion pour la table PANIER**/

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('1','Pr�liminaires/S�ries');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('2','Qualifications');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('3','Demi-finales');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('4','Finales');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('5','Eliminatoires');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('6','Rep�chage');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('7','Match pour le bronze');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('8','Entra�nements');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('9','Match de classement');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('10','Inclassables');


/**Insertion pour la table DEPARTEMENT**/

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('06','Alpes-Maritimes');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('13','Bouches-du-Rh�ne');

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
VALUES                  ('69','Rh�ne');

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
VALUES                  ('987','Nouvelle-Cal�donie');

COMMIT;

/**Insertion pour la table DISCIPLINE**/
INSERT INTO DISCIPLINE
SELECT *
FROM JO2024.DISCIPLINE_IMPORT;

/**Insertion pour la table ATHLETE**/
ALTER TABLE ATHLETE ADD ( 
cdDiscip CHAR(4)
);

ALTER TABLE ATHLETE 
ADD CONSTRAINT fk_cdDiscip FOREIGN KEY (cdDiscip)
REFERENCES DISCIPLINE (cdDiscip);


UPDATE ATHLETE a
SET cdDiscip = (
    SELECT ai.DISCIPLINE
    FROM JO2024.ATHLETE_IMPORT ai
    WHERE ai.numero = a.numAth
      AND ai.DISCIPLINE IS NOT NULL
)
WHERE EXISTS (
    SELECT 1
    FROM JO2024.ATHLETE_IMPORT ai
    WHERE ai.numero = a.numAth
      AND ai.DISCIPLINE IS NOT NULL
);


INSERT INTO SITE (cdSite, numTpSite, cdDpt, nomSite, latitude, longitude)
SELECT DISTINCT 
    e.cdSite, 
    1,
    '06', 
    'NomParDefaut',
    0, 0
FROM JO2024.EPREUVE_IMPORT e
WHERE e.cdSite NOT IN (SELECT cdSite FROM SITE);

INSERT INTO EPREUVE (cdSite, numEpr, cdPanier, cdDiscip, nomEpr, phase, genreEpr, typeEpr, dateDeb, dateFin, tarif, tarifR)
SELECT 
    e.cdSite, 
    e.numEpr, 
    e.cdPanier, 
    e.cdDiscip, 
    e.nomEpr, 
    e.phase, 
    e.genreEpr, 
    e.typeEpr, 
    e.dateDeb, 
    e.dateFin, 
    e.tarif, 
    e.tarifR
FROM JO2024.EPREUVE_IMPORT e
WHERE NOT EXISTS (
    SELECT 1 FROM EPREUVE ep WHERE ep.cdSite = e.cdSite AND ep.numEpr = e.numEpr
);

INSERT INTO ATHLETE (numAth, cdPays, cdNation, nomAth, pnomAth, genreAth, dateNais, cdDiscip)
SELECT ai.numero, ai.cdpays, ai.cdnation, ai.nom, ai.prenom, SUBSTR(ai.genre, 1, 1), ai.birth_date, ai.discipline
FROM JO2024.ATHLETE_IMPORT ai
WHERE ai.numero IN (
    SELECT DISTINCT pi.numAth
    FROM JO2024.PARTICIPATION_IMPORT pi
    WHERE NOT EXISTS (
        SELECT 1 FROM ATHLETE a WHERE a.numAth = pi.numAth
    )
)
AND NOT EXISTS (
    SELECT 1 FROM ATHLETE a WHERE a.numAth = ai.numero
);


INSERT INTO PARTICIPATION (numAth, cdSite, numEpr)
SELECT DISTINCT pi.numAth, pi.cdSite, pi.numEpr
FROM JO2024.PARTICIPATION_IMPORT pi
WHERE NOT EXISTS (
    SELECT 1 FROM PARTICIPATION p
    WHERE p.numAth = pi.numAth
      AND p.cdSite = pi.cdSite
      AND p.numEpr = pi.numEpr
)
AND EXISTS (
    SELECT 1 FROM ATHLETE a
    WHERE a.numAth = pi.numAth
);



CREATE TABLE ACCUEIL (
    cdDiscip CHAR(4) NOT NULL,
    cdSite CHAR(3) NOT NULL
);


DELETE FROM ACCUEIL a
WHERE NOT EXISTS (SELECT 1 FROM DISCIPLINE d WHERE d.cdDiscip = a.cdDiscip)
   OR NOT EXISTS (SELECT 1 FROM SITE s WHERE s.cdSite = a.cdSite);

-- erreur normal car table nom supprimer donc pk deja existante
ALTER TABLE ACCUEIL
ADD CONSTRAINT PK_ACCUEIL PRIMARY KEY (cdDiscip, cdSite);

ALTER TABLE ACCUEIL
ADD CONSTRAINT FK_ACCUEIL_DISCIPLINE FOREIGN KEY (cdDiscip)
REFERENCES DISCIPLINE (cdDiscip);

ALTER TABLE ACCUEIL
ADD CONSTRAINT FK_ACCUEIL_SITE FOREIGN KEY (cdSite)
REFERENCES SITE (cdSite);

-- personne deja inserer ne pas supprimer 
--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1002, 'Mehenni', 'Islam', TO_DATE('2006-08-23', 'YYYY-MM-DD'), 'ESP');
--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1001, 'Lipton', 'Peche', TO_DATE('1990-05-01', 'YYYY-MM-DD'), 'FRA');

--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1003, 'Dojo-Djolo', 'Yannyck', TO_DATE('1995-11-20', 'YYYY-MM-DD'), 'COG');

--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1004, 'Durden', 'Alice', TO_DATE('1994-03-03', 'YYYY-MM-DD'), 'FRA');

--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1005, 'Martin', 'Claire', TO_DATE('1993-08-12', 'YYYY-MM-DD'), 'FRA');


INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1001, e.cdSite, e.numEpr, SYSDATE - (ROWNUM * 7), 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'TRO';

INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1001, e.cdSite, e.numEpr, SYSDATE - 30, 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'CDM' AND ROWNUM = 1;


INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1002, e.cdSite, e.numEpr, SYSDATE - 100, 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'AQC';


INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1003, e.cdSite, e.numEpr, SYSDATE - 200, 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'MRS';
