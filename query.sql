USE boutique

SELECT nom, prenom, email
FROM client;

SELECT date_commande, montant_total
FROM commandes
WHERE montant_total >= 100
ORDER BY montant_total DESC;

SELECT client.nom , client.prenom,  fidelite.numero_carte_unique
INNER JOIN cartes_fidelite AS fidelite ON fidelite.id_client = client.id_client;


SELECT client.nom, client.prenom COUNT 
