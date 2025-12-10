DROP DATABASE IF EXISTS compta;

CREATE DATABASE comtpa;

USE compta;

CREATE TABLE ARTICLE (
    ID          INT             AUTO_INCREMENT PRIMARY KEY,
    REF         VARCHAR(3)      NOT NULL,
    DESIGNATION TEXT            NOT NULL,
    PRIX        DECIMAL(5,2)    NOT NULL,
    ID_FOU      INT             NOT NULL
);

CREATE TABLE FOURNISSEUR (
    ID          INT             AUTO_INCREMENT PRIMARY KEY,
    NOM         VARCHAR(50)            NOT NULL
);

CREATE TABLE BON (
    ID          INT             AUTO_INCREMENT PRIMARY KEY,
    NUMERO      VARCHAR(10)     NOT NULL,
    DATE_CMDE   DATE            NOT NULL,
    DELAI       INT             NOT NULL,
    ID_FOU      INT             NOT NULL
);

CREATE TABLE COMPO (
    ID          INT             AUTO_INCREMENT PRIMARY KEY,
    QTE         INT             NOT NULL,
    ID_ART      INT             NOT NULL,
    ID_BON      INT             NOT NULL
);

ALTER TABLE ARTICLE
    ADD CONSTRAINT  fk_article_fournisseur
    FOREIGN KEY     (ID_FOU)   REFERENCES FOURNISSEUR(ID);

ALTER TABLE BON
    ADD CONSTRAINT  fk_bon_fournisseur
    FOREIGN KEY     (ID_FOU)   REFERENCES FOURNISSEUR(ID);

ALTER TABLE COMPO
    ADD CONSTRAINT  fk_compo_article
    FOREIGN KEY     (ID_ART)   REFERENCES ARTICLE(ID);

ALTER TABLE COMPO
    ADD CONSTRAINT  fk_compo_bon
    FOREIGN KEY     (ID_BON)   REFERENCES BON(ID);