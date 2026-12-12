
-- // creation des tableau
CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL
);


CREATE TABLE produits (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prix DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);


CREATE TABLE commandes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    produit_id INT NOT NULL,
    quantite INT NOT NULL,
    date_commande DATE NOT NULL,

    FOREIGN KEY (client_id) REFERENCES clients(id),
    FOREIGN KEY (produit_id) REFERENCES produits(id)
);

-- inserstion des donnes

INSERT INTO clients (nom, ville) VALUES
('Youssef', 'Casablanca'),
('Amine', 'Rabat'),
('Sara', 'Tanger'),
('Hamza', 'Casablanca'),
('Salma', 'Fes');


INSERT INTO produits (nom, prix, stock) VALUES
('Clavier', 150, 10),
('Souris', 80, 25),
('Ecran', 1200, 5),
('Casque', 300, 0),
('Webcam', 450, 8);

INSERT INTO commandes
(client_id, produit_id, quantite, date_commande)
VALUES
(1, 1, 2, '2026-01-10'),
(2, 3, 1, '2026-01-11'),
(1, 2, 3, '2026-01-12'),
(3, 5, 1, '2026-01-13'),
(4, 1, 1, '2026-01-14'),
(5, 4, 2, '2026-01-15');


-- challenge1 : afiicher tous les client 
SELECT * FROM clients;
-- [ ] 2. Afficher seulement les noms et les villes des clients.
SELECT nom , ville  FROM clients;
-- [ ] 3. Afficher les produits dont le prix est supérieur à 200.
SELECT * FROM produits WHERE prix>200
-- 4. Afficher les produits dont le stock est égal à 0.[ ]
SELECT * FROM  produits WHERE stock=0
-- [] 5. Afficher les clients qui habitent à Casablanca.
SELECT * FROM clients WHERE ville = 'Casablanca'
-- trier les produits par prix décroissant.
SELECT * FROM  produits ORDER BY prix desc;
-- 7. Afficher les 3 produits les moins chers.
SELECT * FROM produits ORDER BY prix asc limit 3; 
-- 8. Ajouter un nouveau client.
INSERT INTO client (nom, ville) values ('youssef w','Ouled taima');
-- [ ] 9. Modifier la ville du client Amine vers Marrakech.
UPDATE clients SET ville = 'Marrackech' where nom = 'Amine'