USE Oilrefineries;

INSERT INTO Refinery_Production (RefineryName, Date, CrudeProcessed, DieselProduced, PetrolProduced, SulphurContent)
VALUES
('Reliance Jamnagar', '2025-01-01', 50000, 20000, 25000, 0.5),
('Reliance Jamnagar', '2025-01-02', 52000, 21000, 26000, 0.45),
('IOCL Paradip', '2025-01-01', 40000, 17000, 20000, 0.6),
('IOCL Paradip', '2025-01-02', 41000, 17200, 20500, 0.58);
SELECT * FROM Refinery_Production;