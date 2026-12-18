--AFFICHER CHAQUE LIVRAISON AVEC LE NOM DU LIVREUR RESPONSABLE EN UTILISANT UNE JOINTURE
SELECT deliveries.id,deliveries.order_reference,couriers.name 
FROM deliveries
INNER JOIN couriers ON deliveries.courier_id = couriers.id;

--AFFICHER TOUS LES LIVREURS AVEC LE NOMBRE DE LIVRAISONS ACCOCIÉES,Y COMPRIS CEUX QUI N'ONT EFFECTUÉ AUCUNE LIVRAISON 
SELECT couriers.name,COUNT(deliveries.id) AS nombre_livraisons
FROM couriers 
LEFT JOIN deliveries ON couriers.id = deliveries.courier_id
GROUP BY couriers.id,couriers.name;

--IDENTIFIER LES LIVREURS QUI N'ONT ENCORE EFFECTUÉ AUCUNE LIVRAISON
SELECT couriers.name
FROM couriers
LEFT JOIN deliveries ON couriers.id= deliveries.courier_id
WHERE deliveries.id IS NULL;

--CALCULER LE MONTANT TOTAL DES LIVRAISONS EFFECTUÉES PAR CHAQUE LIVREUR
SELECT couriers.name,SUM(deliveries.amount) AS montant_total
FROM couriers
LEFT JOIN deliveries ON couriers.id=deliveries.courier_id 
GROUP BY couriers.id,couriers.name;

--CALCULER LE NOMBRE DE LIVRAISON EFFECTUÉES POUR CHAQUE LIVREUR 
SELECT couriers.name,COUNT(deliveries.id) AS nombre_livraison
FROM couriers
LEFT JOIN deliveries ON couriers.id=deliveries.courier_id AND deliveries.status='delivered'
GROUP BY couriers.id,couriers.name;

--IDENTIFIER LES LIVREURS DONT LE MONTANT TOTAL DES LIVRAISONS DÉPASSÉ 5000 DH
SELECT couriers.name,SUM(deliveries.amount) AS montant_total_livraison
FROM deliveries
INNER JOIN couriers ON deliveries.courier_id=couriers.id
GROUP BY couriers.id,couriers.name
HAVING SUM(deliveries.amount)>5000;

--IDENTIFIER LE MOIS PENDANT LEQUEL LE MONTANT TOTAL DES LIVRAISONS ÉTAIT LE PLUS ÉLEVÉ
SELECT MONTH(delivery_date) AS mois, SUM(amount) AS montant_total
FROM deliveries
GROUP BY MONTH(delivery_date)
ORDER BY montant_total DESC LIMIT 1;

--AFFICHER LES LIVRAISONS DONT LE MONTANT EST SUPÉRIEUR A LA MOYENNE DES LIVRAISON
SELECT deliveries.id, deliveries.order_reference,deliveries.amount
FROM deliveries
WHERE amount > (SELECT AVG(amount) FROM deliveries);

--COMPARER LE MONTANT TOTAL DES LIVRAISONS ENTRE DEUX MOIS DIFFÉRENTS
SELECT MONTH(deliveries.delivery_date) AS mois , SUM(deliveries.amount) AS montant_total
 FROM deliveries
WHERE MONTH(delivery_date) IN (5,12) GROUP BY MONTH(delivery_date);