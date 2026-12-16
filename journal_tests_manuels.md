
# Journal des tests manuels - BiblioTech

**Projet :** BiblioTech  
**Base de données :** bibliotech_test  
**SGBD :** PostgreSQL 17  
**Date :** 16/12/2026

---

## 1. Objectif

Ce journal permet de documenter les tests manuels réalisés sur la base de données BiblioTech afin de vérifier que les contraintes empêchent l'enregistrement de données incohérentes.

Les tests sont effectués sur la base `bibliotech_test` pour protéger les données de la base principale `bibliotech`.

---

## 2. Test UNIQUE - Email des adhérents

**Objectif :** Vérifier que deux adhérents ne peuvent pas utiliser la même adresse e-mail.

**Action réalisée :** Tentative d'insertion d'un nouvel adhérent avec une adresse e-mail déjà utilisée (`mohamed@mail.com`).

**Résultat attendu :** PostgreSQL refuse l'insertion à cause de la contrainte UNIQUE.

**Résultat obtenu :**

```text
ERROR: duplicate key value violates unique constraint
"adherents_email_key"

DETAIL: Key (email)=(mohamed@mail.com) already exists.
```

**Statut :** RÉUSSI

![Test UNIQUE Email](./docs/01-test-email-unique.png)

---

## 3. Test UNIQUE - ISBN des ouvrages

**Objectif :** Vérifier que deux ouvrages ne peuvent pas avoir le même ISBN.

**Action réalisée :** Tentative d'insertion d'un ouvrage avec un ISBN déjà utilisé (`9782020014564`).

**Résultat attendu :** PostgreSQL refuse l'insertion à cause de la contrainte UNIQUE.

**Résultat obtenu :**

```text
ERROR: duplicate key value violates unique constraint
"ouvrages_isbn_unique"

DETAIL: Key (isbn)=(9782020014564) already exists.
```

**Statut :** RÉUSSI

![Test UNIQUE ISBN](./docs/02-test-isbn-unique.png)

---

## 4. Test ON DELETE RESTRICT - Suppression d'un adhérent

**Objectif :** Vérifier qu'un adhérent ayant des prêts associés ne peut pas être supprimé.

**Action réalisée :** Tentative de suppression de l'adhérent ayant l'identifiant 1, qui possède des prêts enregistrés dans la table `prets`.

**Résultat attendu :** PostgreSQL refuse la suppression à cause de la contrainte ON DELETE RESTRICT.

**Résultat obtenu :**

```text
ERROR: update or delete on table "adherents"
violates foreign key constraint "prets_id_adherents_fkey"
on table "prets"

DETAIL: Key (id)=(1) is still referenced from table "prets".
```

**Statut :** RÉUSSI

**Conclusion :** La suppression est bloquée afin de préserver l'historique des prêts.

![Test ON DELETE RESTRICT](./docs/03-test-delete-restrict.png)

---

## 5. Test CHECK - Nombre minimum d'exemplaires

**Objectif :** Vérifier que le nombre d'exemplaires d'un ouvrage doit être supérieur ou égal à 10.

**Action réalisée :** Tentative d'insertion d'un ouvrage avec seulement 5 exemplaires.

**Résultat attendu :** PostgreSQL refuse l'insertion à cause de la contrainte CHECK.

**Résultat obtenu :**

```text
ERROR: new row for relation "ouvrages"
violates check constraint
"ouvrages_nomber_exemplaires_check"

DETAIL: Failing row contains
(9999, Livre test invalide, Auteur test,
ISBN-TEST-9999, 2026, 5).
```

**Statut :** RÉUSSI

**Conclusion :** La contrainte CHECK empêche l'enregistrement d'un ouvrage ayant moins de 10 exemplaires.

![Test CHECK](./docs/04-test-check.png)

---

## 6. Test DEFAULT - Valeurs par défaut

- **Objectif :** Vérifier que le statut d'un nouvel adhérent
  est automatiquement défini à 'actif'.

- **Action réalisée :** Insertion d'un adhérent sans préciser
  la valeur de la colonne statut.

- **Résultat attendu :** PostgreSQL attribue automatiquement
  la valeur 'actif'.

- **Résultat obtenu :** Le statut affiché est 'actif'.

- **Nettoyage :** Suppression de l'adhérent de test.

- **Statut :** RÉUSSI

![Test CHECK](./docs/05-test-default.png)

---

## 7. Bilan des tests

| Test | Résultat |
|---|---|
| Email UNIQUE | RÉUSSI |
| ISBN UNIQUE | RÉUSSI |
| Suppression ON DELETE RESTRICT | RÉUSSI |
| Contrainte CHECK | RÉUSSI |
| Valeurs DEFAULT | À COMPLÉTER |

## 8. Conclusion générale

Les tests réalisés confirment que plusieurs contraintes d'intégrité fonctionnent correctement dans la base de données BiblioTech.

Les contraintes UNIQUE empêchent les doublons d'e-mail et d'ISBN.

La contrainte ON DELETE RESTRICT protège l'historique des prêts en empêchant la suppression d'un adhérent encore référencé.

La contrainte CHECK empêche l'insertion d'ouvrages ayant moins de 10 exemplaires.

Le test des valeurs par défaut reste à compléter.

Ces vérifications permettent de renforcer la cohérence et la fiabilité des données de BiblioTech.
