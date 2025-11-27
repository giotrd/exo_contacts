CREATE DATABASE `exo_contacts`;
USE `exo_contacts`;

CREATE TABLE `pays` (
  `iso_3` VARCHAR(3) NOT NULL,
  `nom` VARCHAR(70) NOT NULL,
  `iso_2` VARCHAR(2) NOT NULL,
  `nationalite` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`iso_3`)
);

CREATE TABLE `contacts` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `nom` VARCHAR(70) NOT NULL,
  `prenom` VARCHAR(70) NOT NULL,
  `date_de_naissance` DATE NOT NULL,
  `sexe` VARCHAR(10) NOT NULL,
  `adresse` TEXT NOT NULL,
  `cp` VARCHAR(10) NOT NULL,
  `ville` VARCHAR(70) NOT NULL,
  `pays_iso_3` VARCHAR(3) NOT NULL,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`pays_iso_3`) REFERENCES `pays`(`iso_3`)
);

CREATE TABLE `telephone` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `id_contact` INT(11) NOT NULL,
  `numero` VARCHAR(50) NOT NULL,
  `type` BINARY(1) NOT NULL,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`id_contact`) REFERENCES `contacts`(`id`)
);
