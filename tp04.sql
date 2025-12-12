-- a. Listez les articles dans l’ordre alphabétique des désignations

SELECT * FROM article
ORDER BY DESIGNATION ASC;

-- b. Listez les articles dans l’ordre des prix du plus élevé au moins élevé

SELECT * FROM article
ORDER BY PRIX DESC;

-- c. Listez tous les articles qui sont des « boulons » et triez les résultats par ordre de prix ascendant

SELECT * FROM article
WHERE DESIGNATION LIKE '%boulon%'
ORDER BY PRIX ASC;

-- d Listez tous les articles dont la désignation contient le mot « sachet ».

SELECT * FROM article
WHERE DESIGNATION LIKE '%sachet%';

-- e Listez tous les articles dont la désignation contient le mot « sachet » indépendamment de la casse !

SELECT * FROM article
WHERE LOWER(DESIGNATION) LIKE '%sachet%';

-- f. Listez les articles avec les informations fournisseur correspondantes. Les résultats doivent être triées dans l’ordre alphabétique des fournisseurs et par article du prix le plus élevé au moins élevé.

SELECT A.REF, A.DESIGNATION, A.PRIX, F.NOM
FROM article AS A
JOIN fournisseur AS F ON A.ID_FOU = F.ID
ORDER BY F.NOM ASC, A.PRIX DESC;

-- g. Listez les articles de la société « Dubois & Fils »

SELECT A.REF, A.DESIGNATION, A.PRIX
FROM article as A
JOIN fournisseur F ON A.ID_FOU = F.ID
WHERE F.NOM = 'Dubois & Fils';

-- h. Calculez la moyenne des prix des articles de la société « Dubois & Fils »

SELECT AVG(A.PRIX) AS prix_moyen
FROM article A
JOIN fournisseur F on A.ID_FOU = F.ID
WHERE F.NOM = 'Dubois & Fils';

-- i. Calculez la moyenne des prix des articles de chaque fournisseur

SELECT F.NOM, AVG(A.PRIX) AS prix_moyen
FROM article A
JOIN fournisseur F on A.ID_FOU = F.ID
GROUP BY F.NOM;

-- j. Sélectionnez tous les bons de commandes émis entre le 01/03/2019 et le 05/04/2019 à 12h00.

SELECT * FROM BON
WHERE DATE_CMDE BETWEEN '2019-03-01' AND '2019-04-05';

-- k. Sélectionnez les divers bons de commande qui contiennent des boulons

SELECT DISTINCT B.*
FROM BON B
JOIN COMPO C ON C.ID_BON = B.ID
JOIN article A ON C.ID_ART = A.ID
WHERE A.DESIGNATION LIKE '%boulon%';

-- l. Sélectionnez les divers bons de commande qui contiennent des boulons avec le nom du fournisseur associé.

SELECT DISTINCT B.NUMERO, F.NOM
FROM BON B
JOIN fournisseur F ON B.ID_FOU = F.ID
JOIN COMPO  C ON C.ID_BON = B.ID
JOIN ARTICLE A ON C.ID_ART = A.ID
WHERE A.DESIGNATION LIKE '%boulon%';

-- m. Calculez le prix total de chaque bon de commande

SELECT B.NUMERO,
       SUM(C.QTE * A.PRIX) AS total_bon
FROM BON B
JOIN COMPO   C ON C.ID_BON = B.ID
JOIN ARTICLE A ON A.ID = C.ID_ART
GROUP BY B.NUMERO;

-- n. Comptez le nombre d’articles de chaque bon de commande

SELECT B.ID,
       B.NUMERO,
       SUM(C.QTE) AS nb_articles
FROM BON B
JOIN COMPO C ON C.ID_BON = B.ID
GROUP BY B.ID, B.NUMERO;

-- o. Affichez les numéros de bons de commande qui contiennent plus de 25 articles et affichez le nombre d’articles de chacun de ces bons de commande

SELECT B.NUMERO,
       SUM(C.QTE) AS nb_articles
FROM BON B
JOIN COMPO C ON C.ID_BON = B.ID
GROUP BY B.NUMERO
HAVING SUM(C.QTE) > 25;

--  p. Calculez le coût total des commandes effectuées sur le mois d’avril

SELECT SUM(C.QTE * A.PRIX) AS total_avril
FROM BON B
JOIN COMPO   C ON C.ID_BON = B.ID
JOIN ARTICLE A ON A.ID = C.ID_ART
WHERE B.DATE_CMDE BETWEEN '2019-04-01' AND '2019-04-30';