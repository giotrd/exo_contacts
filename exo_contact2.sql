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

INSERT INTO pays (iso_3, nom, iso_2, nationalite) VALUES
('AFG', 'Afghanistan', 'AF', 'Afghane'),
('ALB', 'Albanie', 'AL', 'Albanaise'),
('DZA', 'Algérie', 'DZ', 'Algérienne'),
('AGO', 'Angola', 'AO', 'Angolaise'),
('ARG', 'Argentine', 'AR', 'Argentine'),
('ARM', 'Arménie', 'AM', 'Arménienne'),
('AUS', 'Australie', 'AU', 'Australienne'),
('AUT', 'Autriche', 'AT', 'Autrichienne'),
('AZE', 'Azerbaïdjan', 'AZ', 'Azerbaïdjanaise'),
('BLR', 'Biélorussie', 'BY', 'Biélorusse'),
('BEL', 'Belgique', 'BE', 'Belge'),
('BOL', 'Bolivie', 'BO', 'Bolivienne'),
('BIH', 'Bosnie-Herzégovine', 'BA', 'Bosniaque'),
('BRA', 'Brésil', 'BR', 'Brésilienne'),
('BGR', 'Bulgarie', 'BG', 'Bulgare'),
('KHM', 'Cambodge', 'KH', 'Cambodgienne'),
('CMR', 'Cameroun', 'CM', 'Camerounaise'),
('CAN', 'Canada', 'CA', 'Canadienne'),
('CHL', 'Chili', 'CL', 'Chilienne'),
('CHN', 'Chine', 'CN', 'Chinoise'),
('COL', 'Colombie', 'CO', 'Colombienne'),
('COD', 'République démocratique du Congo', 'CD', 'Congolaise'),
('CUB', 'Cuba', 'CU', 'Cubaine'),
('CYP', 'Chypre', 'CY', 'Chypriote'),
('CZE', 'République Tchèque', 'CZ', 'Tchèque'),
('FRA', 'France', 'FR', 'Française'),
('ITA', 'Italie', 'IT', 'Italienne');
