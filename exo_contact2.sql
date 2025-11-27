CREATE DATABASE `exo_contacts`;
USE `exo_contacts`;

CREATE TABLE `pays` (
  `iso_3` VARCHAR(3) NOT NULL,
  `nom` VARCHAR(70) NOT NULL,
  `iso_2` VARCHAR(2) NOT NULL,
  `nationalite` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`iso_3`)
);


