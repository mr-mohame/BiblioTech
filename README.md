# BiblioTech — Gestion d'une médiathèque

## 1. Présentation du projet

**BiblioTech** est un projet de gestion de médiathèque réalisé avec PostgreSQL et Docker.

L'objectif est de concevoir une base de données permettant de gérer les adhérents, les ouvrages, les catégories et les prêts.

Le projet permet notamment de :
- Gérer les informations des adhérents.
- Enregistrer et consulter les ouvrages.
- Organiser les ouvrages par catégories.
- Enregistrer les emprunts et les retours.
- Identifier les prêts en retard.
- Consulter des statistiques sur l'activité de la médiathèque.

## 2. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| PostgreSQL 17 | Système de gestion de base de données |
| Docker | Exécution de PostgreSQL dans un conteneur |
| Colima | Environnement Docker sur macOS |
| SQL | Création, manipulation et interrogation des données |
| Draw.io | Réalisation du diagramme Entité-Relation |
| Git / GitHub | Gestion et versionnement du projet |

## 3. Structure du projet

```text
BiblioTech/
│
├── schema.sql
│
├── data/
│   ├── insert_data.sql
│   ├── insert_ouvrages.sql
│   ├── insert_categories.sql
│   ├── insert_ouvrage_categorie.sql
│   └── insert_prets.sql
│
├── queries/
│   └── queries.sql
│
├── docs/
│   ├── schema-erd.png
│   ├── 01-test-email-unique.png
│   ├── 02-test-isbn-unique.png
│   ├── 03-test-delete-restrict.png
│   ├── 04-test-check.png
│   └── 05-test-default.png
│
├── journal_tests_manuels.md
│
└── README.md
```

## 4. Modélisation de la base de données

Le projet utilise cinq tables principales :

| Table | Description |
|---|---|
| ADHERENTS | Informations des adhérents |
| OUVRAGES | Informations des ouvrages |
| PRETS | Historique des emprunts et des retours |
| CATEGORIES | Catégories des ouvrages |
| OUVRAGE_CATEGORIE | Association entre ouvrages et catégories |

### Diagramme Entité-Relation (ERD)

Le diagramme représente les entités, leurs attributs, les clés primaires, les clés étrangères et les relations entre les tables.

![Diagramme Entité-Relation de BiblioTech](./docs/ERD_bibliotech.png)

*Remplacer ce fichier par la capture réelle du diagramme ERD.*

## 5. Installation et configuration

### Prérequis

Avant de commencer, il faut disposer de :

- Docker CLI
- Colima
- PostgreSQL (image Docker)

### Démarrer l'environnement Docker

Sur macOS, démarrer Colima :

```bash
colima start
```

Démarrer le conteneur PostgreSQL existant :

```bash
docker start bibliotech-db
```

Vérifier que le conteneur fonctionne :

```bash
docker ps
```

### Configuration du conteneur

Le conteneur PostgreSQL utilise les paramètres suivants :

| Paramètre | Valeur |
|---|---|
| Nom du conteneur | bibliotech-db |
| Image | postgres:17 |
| Utilisateur | admin |
| Mot de passe | admin |
| Port | 5432 |

*Pour un nouvel environnement, il faut créer et démarrer un conteneur PostgreSQL avec une configuration équivalente.*

## 6. Recréer la base de données

Les étapes suivantes permettent de reconstruire une base de test depuis zéro.

**Attention :** les commandes de suppression concernent uniquement `bibliotech_test`. Ne les exécutez pas sur la base principale `bibliotech`.

### Étape 1 : créer une base de test

Si une ancienne base de test existe, la supprimer depuis la base `postgres` :

```bash
docker exec -it bibliotech-db psql -U admin -d postgres
```

Dans PostgreSQL :

```sql
DROP DATABASE IF EXISTS bibliotech_test WITH (FORCE);
```

Créer la nouvelle base :

```sql
CREATE DATABASE bibliotech_test;
```

Quitter PostgreSQL :

```sql
\q
```

### Étape 2 : créer les tables

Depuis la racine du projet BiblioTech :

```bash
docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < schema.sql
```

Cette commande exécute le fichier `schema.sql` et crée les cinq tables.

### Étape 3 : vérifier les tables

Se connecter à la base :

```bash
docker exec -it bibliotech-db psql -U admin -d bibliotech_test
```

Afficher les tables :

```sql
\dt
```

Les cinq tables attendues sont :

- adherents
- ouvrages
- prets
- categories
- ouvrage_categorie

### Étape 4 : insérer les données

Les fichiers d'insertion doivent être exécutés dans l'ordre suivant :

**1. Adhérents**

```bash
docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < data/insert_data.sql
```

**2. Ouvrages**

```bash
docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < data/insert_ouvrages.sql
```

**3. Catégories**

```bash
docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < data/insert_categories.sql
```

**4. Associations entre ouvrages et catégories**

```bash
docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < data/insert_ouvrage_categorie.sql
```

**5. Prêts**

```bash
docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < data/insert_prets.sql
```

L'ordre respecte les dépendances entre les tables et les clés étrangères.

### Étape 5 : vérifier les données

Exécuter :

```sql
SELECT 'adherents' AS table_name, COUNT(*) AS total FROM adherents
UNION ALL
SELECT 'ouvrages', COUNT(*) FROM ouvrages
UNION ALL
SELECT 'categories', COUNT(*) FROM categories
UNION ALL
SELECT 'ouvrage_categorie', COUNT(*) FROM ouvrage_categorie
UNION ALL
SELECT 'prets', COUNT(*) FROM prets;
```

Résultats attendus :

| Table | Nombre de lignes |
|---|---:|
| adherents | 12 |
| ouvrages | 20 |
| categories | 5 |
| ouvrage_categorie | 31 |
| prets | 15 |

## 7. Requêtes SQL

Le fichier `queries/queries.sql` contient les requêtes documentées qui répondent aux besoins du client.

Les requêtes couvrent notamment :

- La consultation des adhérents actifs.
- La consultation des ouvrages.
- L'affichage des prêts avec les informations des adhérents et des ouvrages.
- L'affichage de tous les ouvrages, même jamais empruntés.
- L'affichage de tous les adhérents, même sans prêt.
- Le comptage des prêts par adhérent.
- Le comptage des ouvrages par catégorie.
- Le calcul des totaux et des moyennes des exemplaires.

Les concepts SQL utilisés comprennent :

`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `INNER JOIN`, `LEFT JOIN`, `COUNT()`, `SUM()`, `AVG()`, `GROUP BY` et `HAVING`.

### Exécuter les requêtes

Depuis le terminal Mac :

```bash
docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < queries/queries.sql
```

Cette commande permet d'exécuter toutes les requêtes du fichier.

## 8. Contraintes et intégrité des données

Plusieurs contraintes sont utilisées pour garantir la cohérence des données.

| Contrainte | Rôle |
|---|---|
| PRIMARY KEY | Identifier chaque ligne de manière unique |
| FOREIGN KEY | Garantir les relations entre les tables |
| UNIQUE | Empêcher les valeurs dupliquées |
| NOT NULL | Interdire les valeurs obligatoires manquantes |
| CHECK | Imposer une condition sur les données |
| DEFAULT | Définir une valeur automatique |

Exemples de règles vérifiées :

- L'adresse e-mail d'un adhérent doit être unique.
- Le numéro ISBN d'un ouvrage doit être unique.
- Le nombre d'exemplaires doit être supérieur ou égal à 10.
- Un adhérent ayant des prêts associés ne peut pas être supprimé en raison de `ON DELETE RESTRICT`.
- Le statut d'un nouvel adhérent peut prendre automatiquement la valeur `actif`.

**Remarque :** ces contraintes doivent être présentes dans `schema.sql` pour être reproduites lors de chaque nouvelle installation.

## 9. Tests manuels

Les tests manuels ont pour objectif de vérifier que les contraintes empêchent l'enregistrement de données incohérentes.

Les principaux tests réalisés :

| Test | Objectif |
|---|---|
| Email UNIQUE | Empêcher les e-mails en double |
| ISBN UNIQUE | Empêcher les ISBN en double |
| ON DELETE RESTRICT | Protéger l'historique des prêts |
| CHECK | Refuser un nombre d'exemplaires inférieur à 10 |
| DEFAULT | Attribuer automatiquement le statut actif |

### Captures des tests

**Test 1 : Email UNIQUE**

![Test Email UNIQUE](./docs/01-test-email-unique.png)

**Test 2 : ISBN UNIQUE**

![Test ISBN UNIQUE](./docs/02-test-isbn-unique.png)

**Test 3 : ON DELETE RESTRICT**

![Test suppression RESTRICT](./docs/03-test-delete-restrict.png)

**Test 4 : CHECK**

![Test CHECK](./docs/04-test-check.png)

**Test 5 : Test DEFAULT**

![Test CHECK](./docs/05-test-default.png)

### Journal des tests

Tous les tests manuels et leurs résultats sont documentés dans le fichier :

[`journal_tests_manuels.md`](journal_tests_manuels.md)

Ce document contient les objectifs, les actions réalisées, les résultats attendus et les résultats obtenus.

## 10. Conclusion

Le projet BiblioTech permet de mettre en pratique la conception d'une base de données relationnelle avec PostgreSQL.

Il couvre la modélisation des données, la création des tables, les relations entre les entités, l'insertion des données, les requêtes SQL, les agrégations et les tests d'intégrité.

L'objectif est de disposer d'une base de données structurée, cohérente et reproductible, pouvant être reconstruite à partir des scripts SQL du projet.
