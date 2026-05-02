USE fraud_db;

-- Insert Customers
INSERT INTO Customers VALUES
(1, 'Ekta', '2025-04-01', 'Kolkata'),
(2, 'Rahul', '2025-05-01', 'Delhi'),
(3, 'Ananya', '2025-05-20', 'Mumbai');

-- Insert Transactions
INSERT INTO Transactions VALUES 
(101, 1, 500, '2026-05-02 10:00:00', 'Kolkata', 'UPI'),
(102, 1, 60000, '2026-05-02 10:10:00', 'Kolkata', 'Card'),
(103, 1, 70000, '2026-05-02 10:20:00', 'Delhi', 'Card'),

(104, 2, 200, '2026-05-02 09:00:00', 'Delhi', 'UPI'),
(105, 2, 300, '2026-05-02 09:10:00', 'Delhi', 'UPI'),
(106, 2, 400, '2026-05-02 09:15:00', 'Delhi', 'UPI'),
(107, 2, 500, '2026-05-02 09:20:00', 'Delhi', 'UPI'),
(108, 2, 600, '2026-05-02 09:25:00', 'Delhi', 'UPI'),

(109, 3, 25000, '2026-05-02 08:00:00', 'Mumbai', 'Card'),
(110, 3, 30000, '2026-05-03 10:00:00', 'Kolkata', 'UPI'),
(111, 3, 45000, '2026-05-04 11:00:00', 'Delhi', 'Card');