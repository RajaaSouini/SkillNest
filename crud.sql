use skillnest;

insert into courses(titre , description ,formateur , niveau ,langue, duree, categorie_id, prix , note , nombre_inscrits, statut , date_publication  )VALUES
('React', 'Learn react' , 'Fatima Loun','debutant', 'fr', 45, 1, 279 , 3 , 20 , 'publie' , '2026-03-03');

UPDATE courses 
set description = 'Apprendre react de A à Z' where id = 27;

update courses
set statut = 'brouillon',
    date_publication = NOW()
where statut = 'publie' and categorie_id = 1;

update courses 
set nombre_inscrits = nombre_inscrits + 1
where id=2;

update courses 
set prix = prix * 0.80 
where id = 25 ;

select id,titre,nombre_inscrits from courses where id= 7;

delete from courses where id = 7 ;

--delete from categories where id = 2 ;
--insert into courses(titre , description ,formateur , niveau ,langue, duree, categorie_id, prix , note , nombre_inscrits, statut , date_publication  )VALUES
--('Laravel', 'Learn laravel' , 'Fatima Loun','debutant', 'fr', 0, 1, 279 , 3 , 20 , 'publie' , '2026-03-03');

--insert into categories(nom,description)VALUES
--('Data' , 'Analyse et conception , sql et python');