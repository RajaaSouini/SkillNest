drop database if exists skillnest;
create DATABASE skillnest;                
use skillnest;
create table if NOT exists categories(
    id int AUTO_INCREMENT PRIMARY key,
    nom varchar(100) UNIQUE NOT NULL,
    description TEXT NULL,
    date_creation DATE NOT NULL DEFAULT(CURRENT_TIMESTAMP)
);

CREATE Table courses(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    titre VARCHAR(150) NOT NULL ,
    description VARCHAR(100) NOT NULL,
    formateur VARCHAR(100) NOT NULL ,
    niveau ENUM('debutant' , 'intermediaire' , 'avance') NOT NULL DEFAULT 'debutant',
    langue ENUM('fr' , 'ar' , 'en') NOT NULL DEFAULT 'fr',
    duree INT NOT NULL  check (duree > 0) COMMENT 'En heures',
    categorie_id INT NOT NULL,
    Foreign Key (categorie_id) REFERENCES categories(id) 
    on delete RESTRICT 
    on update CASCADE
);           
alter Table courses
ADD COLUMN  prix DECIMAL(10,2) NOT NULL DEFAULT 0 check(prix >= 0) COMMENT 'En dh',
ADD COLUMN  note DECIMAL(2, 1) NULL check(note >= 0 and note <= 5),     
ADD COLUMN statut ENUM('brouillon' , 'publie') NOT NULL DEFAULT 'brouillon',
ADD COLUMN date_publication DATE NULL;

create Table if not exists apprenants(
    id_apprenant int AUTO_INCREMENT PRIMARY key,
    nom_complet VARCHAR(100) NOT NULL,
    age INT 
);

CREATE Table if NOT exists inscription(
    id_appr INT ,
    id_cours INT,
    PRIMARY KEY(id_appr , id_cours),
    FOREIGN KEY (id_appr) REFERENCES apprenants(id_apprenant) 
    on delete CASCADE on update CASCADE,
    FOREIGN KEY (id_cours) REFERENCES courses(id) 
    on delete CASCADE on update CASCADE,
    date_inscription DATE DEFAULT(CURDATE())
);