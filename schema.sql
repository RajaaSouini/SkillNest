drop database if exists skillnest;
craete DATABASE skillnest;
show DATABASES ;
use skillnest;
create table if NOT exists categories(
    id int AUTO_INCREMENT PRIMARY key,
    nom varchar(100) UNIQUE NOT NULL,
    description TEXT NULL,
    date_creation DATE NOT NULL DEFAULT(CURRENT_TIMESTAMP)
);