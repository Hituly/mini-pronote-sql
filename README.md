# Mini-Pronote SQL

Une architecture de base de données relationnelle complète sous MySQL / MariaDB modélisant un environnement de gestion scolaire (type Pronote), accompagnée de ses scripts de structure (DDL), d'injection (DML) et de requêtes d'exploitation métier.

---

## 🚀 Fonctionnalités & Modélisation

* **Gestion des Utilisateurs & Rôles :** Modèle unifié d'utilisateurs (`users`) découpé en rôles métiers (`students`, `teachers`, `guardians`, `staff`).
* **Scolarité & Structure :** Classes, inscriptions (`enrollment_class`), matières (`subjects`), affectations d'enseignants et salles de cours (`rooms`).
* **Emploi du Temps & Appel :** Créneaux de cours (`timetable_session`), suivi des présences/retards (`attendance`) et justifications (`absence_justification`).
* **Suivi Pédagogique :** Devoirs à rendre (`assignment`), rendus d'élèves (`submission`), évaluations (`evaluation`) et périodes de notes (`grading_period`).
* **Examens & Logistique :** Organisation des épreuves, affectation des salles et répartition des élèves.
* **Communication & Audit :** Messagerie interne (`message`), annonces, pièces jointes (`file_attachment`) et journalisation d'audit (`audit_log`).

---

## 🛠️ Technologies utilisées

* **SGBD :** MySQL 8.0+ / MariaDB (Moteur InnoDB, encodage `utf8mb4`)
* **Langage :** SQL (DDL & DML avancés)
* **Conteneurisation (optionnelle) :** Docker / Docker Compose

---

## 📁 Structure du projet

```text
mini-pronote-sql/
├── 10_ddl.sql    # Schéma de création des tables, index et contraintes de clés étrangères
├── 20_dml.sql    # Jeux de données de test (utilisateurs, classes, cours, évaluations)
└── 30_queries.sql # Requêtes métier d'exploitation (relevés, moyennes, assiduité, logs)
