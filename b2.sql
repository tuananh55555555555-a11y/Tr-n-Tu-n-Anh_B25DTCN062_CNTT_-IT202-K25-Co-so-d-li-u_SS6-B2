DROP TABLE IF EXISTS Rooms;
DROP TABLE IF EXISTS Hotels;

CREATE TABLE Hotels (
    id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(255) NOT NULL,
    city VARCHAR(100)
);

CREATE TABLE Rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    room_name VARCHAR(255),
    price_per_night DECIMAL(15, 2),
    created_at DATE,
    FOREIGN KEY (hotel_id) REFERENCES Hotels(id)
);

INSERT INTO Hotels (hotel_name, city) VALUES 
('Sheraton', 'Hà Nội'),
('InterContinental', 'Đà Nẵng'),
('Pullman', 'TP.HCM');

INSERT INTO Rooms (hotel_id, room_name, price_per_night, created_at) VALUES 
(1, 'Standard Single', 1500000, '2026-01-10'),
(1, 'Deluxe Double', 2500000, '2026-01-12'),
(2, 'Ocean View', 3000000, '2026-02-15'),
(2, 'Presidential Suite', 10000000, '2026-02-16'),
(3, 'Superior Room', 2000000, '2026-03-01'),
(3, 'Executive Suite', 4500000, '2026-03-05');

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;