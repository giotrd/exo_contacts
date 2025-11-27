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


INSERT INTO contacts (nom, prenom, date_de_naissance, sexe, adresse, cp, ville, pays_iso_3) VALUES
('Dupont', 'Jean', '1990-03-12', 'Homme', '12 rue des Lilas', '75000', 'Paris', 'FRA'),
('Ivanov', 'Olga', '1985-11-04', 'Femme', '8 Lenina Street', '25440', 'Minsk', 'BLR'),
('Martinez', 'Carlos', '1992-07-22', 'Homme', 'Calle Rosa 15', '41220', 'Buenos Aires', 'ARG'),
('Nguyen', 'Linh', '1998-02-14', 'Femme', '23 Hoang Street', '56320', 'Hanoi', 'CHN'),
('Kowalski', 'Anna', '1995-05-30', 'Femme', '5 Krakowska', '15420', 'Varsovie', 'CZE'),
('Rossi', 'Marco', '1988-09-18', 'Homme', 'Via Roma 12', '11011', 'Rome', 'ITA'),
('Silva', 'João', '1993-12-01', 'Homme', 'Rua Verde 77', '11001', 'Rio', 'BRA'),
('Nowak', 'Ewa', '1991-01-10', 'Femme', 'Zlota 6', '00120', 'Sofia', 'BGR'),
('Miller', 'Samuel', '1986-08-25', 'Homme', 'Queen Street 74', '12500', 'Toronto', 'CAN'),
('Lee', 'Min-Ji', '1999-06-03', 'Femme', 'River 9', '02000', 'Seoul', 'CHN');

INSERT INTO telephone (id_contact, numero, type) VALUES
(1, '0601020304', 0x01),
(2, '+375291234567', 0x02),
(3, '+541123456789', 0x01),
(4, '+8615012345678', 0x01),
(5, '+420601223344', 0x02),
(6, '+390612345678', 0x01),
(7, '+552199887766', 0x01),
(8, '+35928123456', 0x02),
(9, '+14165557788', 0x01),
(10, '+821012345678', 0x01);
