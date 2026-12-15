use skillnest;
insert INTO categories(nom, description) VALUES
('Developpement web' , 'HTML CSS & Javascript , php and framworks'),
('Data' , 'Analyse et conception , sql et python'),
('Design', 'Figma , balsamiq'),
('Marketing' , 'bureatique , marketing digital'),
('Langues' , 'French , english , espagnol'),
('Programmation' , 'Machine learning , Java , java advanced , deep learning');

insert into courses(titre, description, formateur, niveau, langue, duree, categorie_id, prix, note, nombre_inscrits, statut, date_publication) VALUES
('Html et CSS','Creer et styliser des pages web','Achraf chaoub', 'intermediaire', 'en', 45 , 1 , 300 , 4 , 10 , 'publie','2026-01-12'),
('Javascript','Rendre les pages web interactives', 'Rajaa Souini', 'avance', 'fr', 120 , 1 , 0 , 5 , 12 , 'publie', '2026-02-08'),
('Php','Développer des sites web dynamiques', 'Mohammed yassine bahajou', 'intermediaire', 'fr', 90 , 1 , 400 , 3 , 20 , 'publie', '2026-01-25'),
('POO','Apprendre poo', 'Abdeladim Abid', 'intermediaire', 'fr', 100 , 1 , 300 , 4 , 13 , 'publie', '2026-11-25'),
('UML','Savoir les diagrammes uml', 'Housni Ouchad', 'debutant', 'fr', 90 , 2 , 300 , 4 , 10 , 'publie', '2026-04-22'),
('Diagramme de conception', 'Concevoir les diagrammes d un projet','Omar Souini', 'avance', 'fr', 90 , 2 , 444 , 4 , 10 , 'publie', '2026-05-10'),
('Sql et mySql', 'Apprendre mysql','Soufiane Boushaba', 'debutant', 'en', 90 , 2 , 300 , 2 , 10 , 'brouillon', '2026-04-22'),
('sql & python','Apprendre sql avec python', 'Rajaa Souini', 'intermediaire', 'ar', 90 , 2 , 653 , 5 , 15 , 'publie', '2026-07-22'),
('Docker mySql','Apprendre docker mysql', 'Fahd Rhazoui', 'avance', 'en', 90 , 2 , 0 , 4 , 30 , 'brouillon', '2026-10-20'),
('Mysql Workbench','Travailler par workbensh', 'Achraf chaoub', 'intermediaire', 'en', 90 , 2 , 300 , 4 , 18 , 'publie', '2026-11-25'),
('Charte graphique','Savoir creer la charte graphique', 'Housni Ouchad', 'debutant', 'fr', 60 , 3 , 300 , 2 , 18 , 'publie', '2026-05-22'),
('Figma','Utliser figma pour creer un prototype', 'Fahd Rhazoui', 'intermediaire', 'ar', 100 , 3 , 300 , 4 , 9 , 'publie','2026-06-22'),
('Figma to html-CSS','Passer de figma vers le site web', 'Housni Ouchad', 'avance', 'en', 100 , 3 ,565 , 5 , 24 , 'publie', '2026-04-26'),
('wireframes-Prototypes','Comment creer des wireframes et prototypes', 'Omar Souini', 'intermediaire', 'ar', 90 , 3 , 765 , 4 , 26 , 'publie', '2026-04-22'),
('Design web sites','comment faire des design des sites', 'Achraf chaoub', 'debutant', 'fr',120 , 3 , 0 , 4 , 24 , 'publie','2026-08-15'),
('Marketing digital','formation bases marketing digital', 'Omar Souini', 'intermediaire', 'fr', 45 , 4 , 0 , 2 , 10 , 'publie', '2026-03-13'),
('Entreupreuneuriat', 'apprendre l entrepreneuriat','Mohammed yassine bahajou', 'avance', 'en', 90 , 4 , 300 , 3 , 17 , 'publie', '2026-12-13'),
('Comptabilite','c est quoi la comptabilite', 'Mohammed yassine bahajou', 'intermediaire', 'fr', 90 , 5 , 578 , 4 , 10 , 'publie', '2026-10-14'),
('Marketing & statiqtiques','apprendre marketing et statistiques', 'Achraf chaoub', 'intermediaire', 'fr', 90 , 5 , 300 , 3 , 19 , 'publie', '2026-10-13'),
('French', 'Francais à zero','Soufiane Boushaba', 'debutant', 'fr', 45 , 5 , 0 , 4 , 10 , 'publie','2026-10-13'),
('English speeking','Devenir expert en anglais', 'Rajaa Souini', 'avance', 'fr', 90 , 5 ,579 , 4 , 19 , 'publie', NULL),
('Java','lear JAVA', 'Omar Souini', 'intermediaire', 'en', 90 , 6 , 432 , 4 , 10 , 'brouillon', '2026-10-13'),
('Langage C','Apprendre langage C', 'Achraf chaoub', 'avance', 'ar',120 , 6 , 300 , 4 , 10 , 'publie', '2026-11-03'),
('C++', 'Apprendre C++ pas par pas' ,'Soufiane Boushaba', 'intermediaire', 'en', 60 , 6 , 300 , 5 , 8 , 'publie', '2026-11-25'),
('C#', 'Apprendre C# pas par pas','Soufiane Boushaba', 'debutant', 'ar', 60 , 6 , 199 , 5 , 10 , 'brouillon', NULL);

--Tester supprimer restrict et update cascade
--DELETE from categories where id = 6 ;
--update categories set id = 10 where id = 6 ;

--Describe courses ;
--Describe courses prix ; 
--show tables;
--show create table courses;
--show columns from courses;
