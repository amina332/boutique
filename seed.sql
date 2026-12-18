USE boutique

INSERT INTO clients (id_client, nom, prenom, email) VALUES
(1, 'Alaoui','Yassine', 'yassine.alaoui@exemple.com'),
(2, 'XXXX', 'marwa', 'marwa.xxxx@exemple.com'),
(3, 'tazi', 'ghita', 'ghita.tazi@exemplle.com')
(4, 'yyy', 'rayane', 'rayane.yyy@exemple.com');

INSERT INTO carte_fidelite (id_carte,numero_carte_unique, date_creation, id_client) VALUES
(1,'001','10-12-2026',3),
(2,'002', '11-12-2026',1),
(3,'003', '12-12-2026',4);

INSERT INTO commandes(id_commandes, date_commande,montant_total, id_clients) VALUES
(1, '2026-04-02',  85.50, 1),
(2, '2026-04-18', 230.00, 1),
(3, '2026-05-05', 100.00, 1),
(4, '2026-05-12',  45.75, 2),
(5, '2026-06-01', 310.20, 2),
(6, '2026-06-20',  60.00, 3),
(7, '2026-07-03', 175.00, 5);
