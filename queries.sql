use skillnest;
select * from courses;
select titre,formateur,prix from courses;
select titre,formateur,prix,statut from courses 
where statut = 'publie';
SELECT titre,formateur,prix from courses
WHERE prix = 0;
SELECT titre,langue,niveau from courses WHERE
niveau = 'debutant' AND langue = 'fr';

SELECT titre,prix from courses where prix BETWEEN 100 and 300 ;

SELECT titre,prix from courses where prix BETWEEN 100 and 300 
and titre = 'C#';

SELECT titre,langue from courses where langue = 'fr' or langue = 'en';
SELECT titre from courses where titre LIKE '%C';
SELECT titre from courses where titre LIKE 'C%';
SELECT titre from courses where titre LIKE '%a%';
SELECT titre from courses where titre in ('Java','Figma');
SELECT titre,date_publication from courses 
ORDER BY date_publication DESC;

SELECT titre,note from courses
ORDER BY note DESC LIMIT 5;

SELECT DISTINCT formateur from courses;
UPDATE courses set note = null where categorie_id=2;
SELECT titre,note from courses WHERE
note is NULL;

SELECT COUNT(*) from courses WHERE statut = 'publie';
SELECT ROUND(AVG(prix),2) as moyenne_total FROM courses ;
SELECT SUM(prix) as prix_total from courses;
SELECT MAX(prix) from courses;
SELECT MIN(prix) from courses;
SELECT sum(nombre_inscrits) as total_inscrits from courses;

SELECT sum(prix) * sum(nombre_inscrits) as chiffre_affaires from courses;
SELECT niveau , COUNT(*) as nombre_cours from courses
GROUP BY niveau;
SELECT formateur , sum(nombre_inscrits) as nombre_inscrits_par_format FROM courses
GROUP BY formateur ORDER BY nombre_inscrits_par_format DESC; 

SELECT formateur , COUNT(*) as nombre_cours from courses
where statut = 'publie' GROUP BY formateur  ;

SELECT formateur , COUNT(*) as nombre_cours from courses
where statut = 'publie' GROUP BY formateur   HAVING COUNT(*) >= 3;

--Intersection
SELECT * from apprenants 
INNER join inscription on apprenants.id_apprenant = inscription.id_appr ;

--left join 
SELECT * from apprenants 
LEFT JOIN inscription on apprenants.id_apprenant = inscription.id_appr;

--right join 
SELECT * from apprenants 
RIGHT join inscription on apprenants.id_apprenant = inscription.id_appr;

--full outer join (union)

SELECT * from apprenants
RIGHT JOIN inscription ON apprenants.id_apprenant = inscription.id_appr
UNION
SELECT * from apprenants
LEFT JOIN inscription ON apprenants.id_apprenant = inscription.id_appr;

-- left exclusif a sans b

SELECT * FROM apprenants 
left JOIN inscription on apprenants.id_apprenant = inscription.id_appr 
where inscription.id_appr is null ;

-- right exclusif b sans a

SELECT * FROM apprenants
RIGHT JOIN inscription on apprenants.id_apprenant = inscription.id_appr
WHERE apprenants.id_apprenant is null;

-- full exclusif 

SELECT * FROM apprenants
LEFT JOIN inscription ON apprenants.id_apprenant = inscription.id_appr
WHERE inscription.id_appr IS NULL
UNION
SELECT * FROM apprenants
RIGHT JOIN inscription ON apprenants.id_apprenant = inscription.id_appr
WHERE apprenants.id_apprenant IS NULL;

--cross join 
SELECT * FROM apprenants CROSS JOIN inscription;


