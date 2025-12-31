CREATE DATABASE IF NOT EXISTS BlogDB;
USE BlogDB;

CREATE TABLE Utilisateur (
  id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE,
  mot_de_passe VARCHAR(255) NOT NULL
);

CREATE TABLE Categorie (
  id_categorie INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL
);

CREATE TABLE Commentaire (
  id_commentaire INT AUTO_INCREMENT PRIMARY KEY,
  date_pub DATE,
  contenu TEXT NOT NULL
);

CREATE TABLE Article (
  id_article INT AUTO_INCREMENT PRIMARY KEY,
  titre VARCHAR(122) NOT NULL,
  contenu TEXT NOT NULL,
  date_pub DATE NOT NULL,
  statut ENUM('publier','brouillon'),

  id_user INT,
  id_categ INT,
  id_commentaire INT,

  FOREIGN KEY (id_user) REFERENCES Utilisateur(id_utilisateur),
  FOREIGN KEY (id_categ) REFERENCES Categorie(id_categorie),
  FOREIGN KEY (id_commentaire) REFERENCES Commentaire(id_commentaire)
);
alter table Article add index index_Article(titre);