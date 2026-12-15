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
