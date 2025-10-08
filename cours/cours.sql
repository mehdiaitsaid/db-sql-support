
-- Crée l'utilisateur UNIVERSITY et lui donne un mot de passe (à remplacer).
/*CREATE USER UNIVERSITY IDENTIFIED BY VOTRE_MOT_DE_PASSE
    DEFAULT TABLESPACE users
    TEMPORARY TABLESPACE temp;

-- Donne les droits essentiels de connexion et de création d'objets (tables, etc.).
GRANT CONNECT, RESOURCE TO UNIVERSITY;

-- Donne à l'utilisateur UNIVERSITY l'autorisation d'utiliser l'espace de stockage.
ALTER USER UNIVERSITY QUOTA UNLIMITED ON users;*/

/*
CREATE TABLE PROFESSOR (
    id           NUMBER(5)        NOT NULL, -- Primary Key
    first_name   VARCHAR2(50)     NOT NULL,
    last_name    VARCHAR2(50)     NOT NULL,
    email        VARCHAR2(100)    UNIQUE,
    hire_date    DATE,

    -- Define Primary Key
    CONSTRAINT pk_professor
        PRIMARY KEY (id)
);

CREATE TABLE STUDENT (
    id           NUMBER(7)        NOT NULL, -- Primary Key
    first_name   VARCHAR2(50)     NOT NULL,
    last_name    VARCHAR2(50)     NOT NULL,
    major        VARCHAR2(50),
    enroll_date  DATE             DEFAULT SYSDATE,

    -- Define Primary Key
    CONSTRAINT pk_student
        PRIMARY KEY (id)
);


CREATE TABLE COURSE (
    id           VARCHAR2(10)     NOT NULL, -- Primary Key (e.g., 'CS101')
    course_name  VARCHAR2(100)    NOT NULL,
    credits      NUMBER(2, 1)     NOT NULL,
    professor_id NUMBER(5)        NOT NULL, -- Foreign Key

    -- Define Primary Key
    CONSTRAINT pk_course
        PRIMARY KEY (id),

    -- Define Foreign Key to PROFESSOR table
    CONSTRAINT fk_course_professor
        FOREIGN KEY (professor_id)
        REFERENCES PROFESSOR(id)
);


CREATE TABLE REGISTRATION (
    student_id   NUMBER(7)        NOT NULL, -- Foreign Key 1
    course_id    VARCHAR2(10)     NOT NULL, -- Foreign Key 2
    grade        NUMBER(4, 2), -- Note/20 (e.g., 18.50)
    registration_date DATE        NOT NULL,

    -- Define Composite Primary Key
    CONSTRAINT pk_registration
        PRIMARY KEY (student_id, course_id),

    -- Define Foreign Key to STUDENT table
    CONSTRAINT fk_reg_student
        FOREIGN KEY (student_id)
        REFERENCES STUDENT(id),

    -- Define Foreign Key to COURSE table
    CONSTRAINT fk_reg_course
        FOREIGN KEY (course_id)
        REFERENCES COURSE(id),

    -- Constraint to ensure grade is between 0 and 20
    CONSTRAINT chk_reg_grade
        CHECK (grade BETWEEN 0 AND 20)
);*/


-- Ce script doit être exécuté par l'utilisateur UNIVERSITY.

----------------------------------------------------------------------
-- 1. CRÉATION DES SÉQUENCES
-- Les séquences sont utilisées pour générer des IDs uniques pour les PK des tables.
----------------------------------------------------------------------

-- Séquence pour la table PROFESSOR (commence à 100)
CREATE SEQUENCE professor_seq
START WITH 100
INCREMENT BY 1
NOCACHE;

-- Séquence pour la table STUDENT (commence à 1000)
CREATE SEQUENCE student_seq
START WITH 1000
INCREMENT BY 1
NOCACHE;

----------------------------------------------------------------------
-- 2. INSERTION DES DONNÉES DANS PROFESSOR (Noms Marocains/Arabes)
----------------------------------------------------------------------
INSERT INTO PROFESSOR (id, first_name, last_name, email, hire_date) VALUES (
    professor_seq.NEXTVAL,
    'Fatema Zahra',
    'Sefrioui',
    'fatema.zahra.s@univ.fr',
    DATE '2015-08-01'
);

INSERT INTO PROFESSOR (id, first_name, last_name, email, hire_date) VALUES (
    professor_seq.NEXTVAL,
    'Karim',
    'El Fassi',
    'karim.elfassi@univ.fr',
    DATE '2019-01-15'
);

INSERT INTO PROFESSOR (id, first_name, last_name, email, hire_date) VALUES (
    professor_seq.NEXTVAL,
    'Sara',
    'Alami',
    'sara.alami@univ.fr',
    DATE '2010-05-20'
);

-- Note: Les IDs générés sont 100, 101, et 102

----------------------------------------------------------------------
-- 3. INSERTION DES DONNÉES DANS STUDENT (Noms Marocains/Arabes)
----------------------------------------------------------------------
INSERT INTO STUDENT (id, first_name, last_name, major) VALUES (
    student_seq.NEXTVAL,
    'Amine',
    'Bouazza',
    'Informatique'
);

INSERT INTO STUDENT (id, first_name, last_name, major) VALUES (
    student_seq.NEXTVAL,
    'Malika',
    'Cherkaoui',
    'Gestion'
);

INSERT INTO STUDENT (id, first_name, last_name, major) VALUES (
    student_seq.NEXTVAL,
    'Yassine',
    'Berrada',
    'Informatique'
);

INSERT INTO STUDENT (id, first_name, last_name, major) VALUES (
    student_seq.NEXTVAL,
    'Sofia',
    'Mansour',
    'Droit'
);

INSERT INTO STUDENT (id, first_name, last_name, major) VALUES (
    student_seq.NEXTVAL,
    'Mehdi',
    'Kadiri',
    'Informatique'
);

-- Note: Les IDs générés sont 1000, 1001, 1002, 1003, et 1004

----------------------------------------------------------------------
-- 4. INSERTION DES DONNÉES DANS COURSE
-- Utilisation des IDs Professeur: 100 (Sefrioui), 101 (El Fassi), 102 (Alami)
----------------------------------------------------------------------
INSERT INTO COURSE (id, course_name, credits, professor_id) VALUES (
    'PROG101',
    'Introduction à la Programmation',
    4.0,
    101 -- Karim El Fassi
);

INSERT INTO COURSE (id, course_name, credits, professor_id) VALUES (
    'MNGT200',
    'Principes de Gestion',
    3.5,
    100 -- Fatema Zahra Sefrioui
);

INSERT INTO COURSE (id, course_name, credits, professor_id) VALUES (
    'DROIT300',
    'Droit des Affaires',
    5.0,
    102 -- Sara Alami
);

INSERT INTO COURSE (id, course_name, credits, professor_id) VALUES (
    'DBA401',
    'Administration de Bases de Données',
    4.0,
    101 -- Karim El Fassi
);

----------------------------------------------------------------------
-- 5. INSERTION DES DONNÉES DANS REGISTRATION (Notes/20)
-- Utilisation des IDs Étudiants (1000 à 1004) et des IDs Cours
----------------------------------------------------------------------
-- Amine (1000)
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1000, 'PROG101', 14.50, DATE '2024-09-01');
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1000, 'DBA401', 11.00, DATE '2024-09-01');

-- Malika (1001)
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1001, 'MNGT200', 18.75, DATE '2024-09-01');
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1001, 'DROIT300', 15.00, DATE '2024-09-02');

-- Yassine (1002)
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1002, 'PROG101', 16.00, DATE '2024-09-03');
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1002, 'DBA401', 9.50, DATE '2024-09-03');

-- Sofia (1003)
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1003, 'DROIT300', 17.25, DATE '2024-09-04');

-- Mehdi (1004)
INSERT INTO REGISTRATION (student_id, course_id, grade, registration_date) VALUES (1004, 'MNGT200', 13.00, DATE '2024-09-04');

COMMIT;

-- Le COMMIT est essentiel pour rendre les insertions permanentes.


/*1. Étudiants en Informatique avec plus d’un étudiant par majeure
SELECT major, COUNT(*) AS nb_etudiants
FROM STUDENT
WHERE major = 'Informatique'
GROUP BY major
HAVING COUNT(*) > 1
ORDER BY major ASC;

2. Professeurs embauchés après le 01-01-2015 avec plus d’un par année
SELECT EXTRACT(YEAR FROM hire_date) AS hire_year, COUNT(*) AS nb_professeurs
FROM PROFESSOR
WHERE hire_date > DATE '2015-01-01'
GROUP BY EXTRACT(YEAR FROM hire_date)
HAVING COUNT(*) > 1
ORDER BY hire_year ASC;

3. Cours > 3 crédits avec moyenne des crédits par professeur et total > 7
SELECT professor_id, AVG(credits) AS avg_credits, SUM(credits) AS total_credits
FROM COURSE
WHERE credits > 3
GROUP BY professor_id
HAVING SUM(credits) > 7
ORDER BY professor_id ASC;

4. Inscriptions avec note > 12 et moyenne par cours > 14
SELECT course_id, AVG(grade) AS avg_grade
FROM REGISTRATION
WHERE grade > 12
GROUP BY course_id
HAVING AVG(grade) > 14
ORDER BY course_id ASC;

5. Étudiants inscrits après 01-09-2024 avec plus d’une inscription
SELECT student_id, COUNT(*) AS nb_inscriptions
FROM REGISTRATION
WHERE registration_date > DATE '2024-09-01'
GROUP BY student_id
HAVING COUNT(*) > 1
ORDER BY student_id ASC;*/

