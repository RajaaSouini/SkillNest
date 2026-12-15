use skillnest;
select * from courses;
select titre,formateur,prix from courses;
select titre,formateur,prix,statut from courses 
where statut = 'publie';
SELECT titre,formateur,prix from courses
WHERE prix = 0;
SELECT titre,langue,niveau from courses WHERE
niveau = 'debutant' AND langue = 'fr';