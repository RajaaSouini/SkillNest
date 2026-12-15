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