--1 affiche les adherents actifs
-- pour afficher les 10 premier adherents active classe par order alphabetique
SELECT id, nom, prenom, email 
FROM adherents 
WHERE statut = 'actif' 
ORDER BY nom ASC LIMIT 10;

--2 affiche les ouvrage qui nomber exemplaires >= 10
-- pour afficher les 10 premiers ouvrages possedant au moins 10 exemplaires classe par order alphabetique 
SELECT id, titre, auteur 
FROM ouvrages 
WHERE nomber_exemplaires >= 10 
ORDER BY titre ASC LIMIT 10;

--3 affiche les prest avec les adherants et les ouvrages
SELECT p.id AS id_pret, a.nom, a.prenom, o.titre 
FROM prets p
INNER JOIN adherents a ON p.id_adherents = a.id
INNER JOIN ouvrages o ON p.id_ouvrage = o.id
ORDER BY p.id ASC;

-- 4 afficher les pret avec les informations des adherents
-- pour consulte les information des adherents et leur operations d'emprunt
SELECT a.id AS id_adherent, a.nom, a.prenom, a.email, a.telephone,
p.id AS id_pret, p.data_sortie, p.date_retour_prevue, p.date_retour_reelle
FROM adherents a
INNER JOIN prets p ON a.id = p.id_adherents
ORDER BY a.nom ASc;

--5 affiche tous les ouvrages meme jamais empruntes
SELECT o.id, o.titre, p.id AS id_pret
FROM ouvrages o
LEFT JOIN prets p ON o.id = p.id_ouvrage
ORDER BY o.id ASC;

--6 afficher tous les adherents mem sans pret
-- pour regarder tous les adherents meme sans prets
SELECT a.id, a.nom, a.prenom, p.id AS id_pret
FROM adherents a
LEFT JOIN prets p ON a.id = p.id_adherents
ORDER BY a.nom ASC;

--7 compter les prets par adherent 
-- pour identifier les adherents ayant effectue au moins deux empruntes
SELECT a.id, a.nom, a.prenom, COUNT(p.id) AS nomber_prets
FROM adherents a
INNER JOIN prets p ON a.id = p.id_adherents
GROUP BY a.id, a.nom, a.prenom
HAVING COUNT(p.id) >= 2
ORDER BY nomber_prets DESC;

--8 compter les ouvrages par categorie
--  pour identifier les categories qui possedent au moins deux ouvrages
SELECT c.id, c.libelle, COUNT(oc.id_ouvrage) AS nomber_ouvrages
FROM categories c
INNER JOIN ouvrage_categorie oc ON c.id = oc.id_categorie
INNER JOIN ouvrages o ON oc.id_ouvrage = o.id
GROUP BY c.id, c.libelle
HAVING COUNT(oc.id_ouvrage) >=2
ORDER BY nomber_ouvrages DESC;

--9 calculer le total des exemplaires par auteur
SELECT auteur, SUM(nomber_exemplaires) AS total_exemplaire
FROM ouvrages 
GROUP BY auteur
ORDER BY total_exemplaire DESC;

--10 calculer AVG des exemplaires par autaur 
SELECT auteur, ROUND(AVG(nomber_exemplaires),2) AS moyen_exmplaire
from ouvrages
GROUP BY auteur
ORDER BY moyen_exmplaire ASC;

--11 afficher tous les auteur dans l'ouvrages sans doublon
SELECT DISTINCT auteur FROM ouvrages;


--12 afficher le statu de chaque adherents et chaque status el afficher un seul fois 
SELECT DISTINCT statut FROM adherents;

--13 afficher tous les titres des ouvrages, sans supprimer les doublons.

SELECT titre FROM ouvrages;

--14 affiche les adhérents ayant un statut actif et une date d'inscription après le 1er janvier 2026.
SELECT * FROM adherents
WHERE statut = 'actif' AND date_inscription >= '2026-01-01'
ORDER BY nom ASC;

--15 Le responsable veut afficher les adhérents qui ont un statut actif et suspendu avec utilusation de OR
SELECT * FROM adherents
WHERE statut = 'actif' OR statut='suspendu'
ORDER BY id ASC;

--16 Le responsable veut afficher les adhérents qui ont un statut actif et suspendu et inactif avec utilusation de IN
SELECT * from adherents
where statut in ('actif','suspendu','inactif')
order by id asc;

--17 Le responsable veut afficher les ouvrages publiés entre 2000 et 2020, les deux années incluses
SELECT * from ouvrages
where annee_publication between 2000 and 2020
order by id asc;

--18 Le responsable veut rechercher tous les adhérents dont le nom commence par la lettre A.
SELECT * from adherents
where nom like '%A%'
order by id asc;
-- - A% signifie que le texte commence par A.
-- - %A signifie que le texte se termine par A.
-- - %A% signifie que le texte contient A.

--19 Le responsable veut afficher tous les adhérents dont le nom commence par la lettre a, sans tenir compte des majuscules ou minuscules.
SELECT * FROM adherents
where nom ilike 'b%'
order by id asc;
-- ILIKE 'a%' : même recherche, mais sans distinguer majuscules et minuscules.

--20 Le responsable veut connaître le nombre total d'adhérents inscrits dans la médiathèque.
SELECT COUNT(*) as total_adherents from adherents;
-- sytnax generale
-- SELECT COUNT(*)
-- FROM nom_table
-- WHERE condition;
-- 20 Le responsable veut connaître le nombre total d'exemplaires disponibles dans la médiathèque.
SELECT SUM(nomber_exemplaires) as total_Exemplaire FROM ouvrages;