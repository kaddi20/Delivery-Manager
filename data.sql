
--INSERE 6 LIVREURS DANS LA TABLE COURIER
INSERT INTO couriers(name,phone,vehicle_type,description)
VALUES
    ('Ali','0601020304','car',''),
    ('Samir','0612314567','motorcycle','pour les livraisons'),
    ('Oussama','0638032244','car','available'),
    ('Nizar','0639670234','motorcycle','Chauffeur'),
    ('Nouh','0602474852','car',''),
    ('Omar','0690835417','motorcycle','');


--INSERER 30 LIVRAISONS DANS LA TABLE DELIVERIES
INSERT INTO deliveries(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
    ('ORD-001', 'livraison des vetements', 650.00, 'delivered', '2026-01-21', 1),
    ('ORD-002', 'Livraison de chaussures', 400.00, 'pending', '2026-01-28', 3),
    ('ORD-003', 'Livraison de materiel informatique', 94.00, 'delivered', '2026-02-13', 6),
    ('ORD-004', 'Livraison de livres', 290.00, 'pending', '2026-02-27', 4),
    ('ORD-005', 'Livraison de documents', 22.00, 'pending', '2026-03-11', 2),
    ('ORD-006', 'Livraison de colis electronique', 63.00, 'delivered', '2026-03-28', 5),
    ('ORD-007', 'livraison des vetements', 28.00, 'pending', '2026-04-28', 6),
    ('ORD-008', 'livraison de materiel informatique', 37.00, 'pending', '2026-04-17', 3),
    ('ORD-009', 'livraison des vetements', 600.00, 'delivered', '2026-05-21', 5),
    ('ORD-010', 'livraison de chaussures', 23.00, 'pending', '2026-05-11', 2),
    ('ORD-011', 'livraison des vetements', 800.00, 'delivered', '2026-06-29', 1),
    ('ORD-012', 'livraison des vetements', 100.00, 'pending', '2026-06-23', 4),
    ('ORD-013', 'livraison des vetements', 550.00, 'delivered', '2026-07-16', 3),
    ('ORD-014', 'livraison de chaussures', 400.00, 'pending', '2026-07-10', 6),
    ('ORD-015', 'livraison des vetements', 900.00, 'delivered', '2026-08-20', 2),
    ('ORD-016', 'livraison de materiel informatique', 29.00, 'pending', '2026-08-21', 5),
    ('ORD-017', 'livraison des vetements', 300.00, 'delivered', '2026-09-25', 6),
    ('ORD-018', 'livraison des vetements', 750.00, 'pending', '2026-09-11', 2),
    ('ORD-019', 'livraison de chaussures', 830.00, 'delivered', '2026-10-26', 3),
    ('ORD-020', 'livraison des vetements', 1000.00, 'pending', '2026-10-18', 1),
    ('ORD-021', 'livraison des vetements', 670.00, 'delivered', '2026-11-16', 5),
    ('ORD-022', 'livraison de materiel informatique', 790.00, 'delivered', '2026-11-22', 6),
    ('ORD-023', 'livraison des vetements', 600.00, 'pending', '2026-12-23', 5),
    ('ORD-024', 'livraison de chaussures', 900.00, 'delivered', '2026-12-21', 4),
    ('ORD-025', 'livraison des vetements', 270.00, 'pending', '2026-12-23', 3),
    ('ORD-026', 'livraison des vetements', 2000.00, 'delivered', '2026-12-11', 2),
    ('ORD-027', 'livraison de chaussures', 130.00, 'pending', '2026-12-21', 3),
    ('ORD-028', 'livraison de cartable', 320.00, 'delivered','2026-10-25', 6),
    ('ORD-029', 'livraison de livres', 460.00, 'pending', '2026-12-27', 3),
    ('ORD-030', 'livraison de telephone', 350.00, 'delivered', '2026-06-15', 5);


--MODIFIER UNE LIVRAISON
UPDATE deliveries
SET amount=60
WHERE id=25;

--SUPPRIMER UNE LIVRAISON 
DELETE FROM deliveries
WHERE id = 18;
