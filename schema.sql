DROP DATABASE IF EXISTS boutique;
CREATE DATABASE boutique CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE boutique;
CREATE TABLE clients (
id_client INT UNSIGNED  NOT NULL AUTO_INCREMENT,
nom VARCHAR(50)   NOT NULL,
prenom VARCHAR(50)   NOT NULL,
email VARCHAR(100)  NOT NULL,
PRIMARY KEY (id_client),
CONSTRAINT uq_clients_email UNIQUE (email)
)

CREATE TABLE carte_fidelite(
id_carte INT UNSIGNED NOT NULL AUTO_INCREMENT,
numero de la carte  VARCHAR(50) NOT NULL,
date_de_creation DATE NOT NULL,
client_titulaire VARCHAR(50) NOT NULL,
  CONSTRAINT pk_cartes_fidelite PRIMARY KEY (id_carte),
  CONSTRAINT uq_cartes_numero UNIQUE (numero_carte),
  CONSTRAINT uq_cartes_client UNIQUE (id_client),
  CONSTRAINT fk_cartes_client FOREIGN KEY (id_client)
  REFERENCES clients (id_client)
  ON UPDATE CASCADE
  ON DELETE CASCADE
)

CREATE TABLE commandes(
id_commandes INT UNSIGNED NOT NULL AUTO_INCREMENT,
date_commande  DATE NOT NULL,
montant_total DECIMAL(8,2),
client_passe_la_ccommande VARCHAR(50) NOT NULL,
CONSTRAINT pk_commandes PRIMARY KEY (id_commande),
CONSTRAINT chk_commandes_montant CHECK (montant_total >= 0),
CONSTRAINT fk_commandes_client FOREIGN KEY (id_client)
REFERENCES clients (id_client)
ON UPDATE CASCADE
ON DELETE RESTRICT
)