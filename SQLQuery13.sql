-- Step 1: Create the table with constraints
CREATE TABLE Refinery_Production (
    RecordID INT IDENTITY(1,1) PRIMARY KEY,
    RefineryName NVARCHAR(100),
    ProductionDate DATE,
    CrudeProcessed DECIMAL(12,2) CHECK (CrudeProcessed >= 0),
    DieselProduced DECIMAL(12,2) CHECK (DieselProduced >= 0),
    PetrolProduced DECIMAL(12,2) CHECK (PetrolProduced >= 0),
    SulphurContent DECIMAL(5,2) CHECK (SulphurContent >= 0),
    EnergyConsumption DECIMAL(12,2) CHECK (EnergyConsumption >= 0)
);

-- Step 2: Insert static sample records
INSERT INTO Refinery_Production
(RefineryName, ProductionDate, CrudeProcessed, DieselProduced, PetrolProduced, SulphurContent, EnergyConsumption)
VALUES
('Refinery A', '2025-07-01', 50000, 20000, 25000, 1.2, 1500),
('Refinery A', '2025-07-02', 52000, 21000, 26000, 1.1, 1520),
('Refinery A', '2025-07-03', 51000, 20500, 25500, 1.3, 1490),
('Refinery A', '2025-07-04', 49500, 19800, 24800, 1.2, 1485),
('Refinery B', '2025-07-01', 48000, 19000, 24000, 1.5, 1450),
('Refinery B', '2025-07-02', 49000, 19500, 24500, 1.4, 1465),
('Refinery B', '2025-07-03', 47000, 18500, 23500, 1.6, 1440),
('Refinery B', '2025-07-04', 50000, 20000, 25000, 1.5, 1470);

-- Step 3: Generate daily randomized data for the rest of the month
BEGIN TRY
    DECLARE @Date DATE = '2025-07-05';

    WHILE @Date <= '2025-07-31'
    BEGIN
        -- Refinery A
        DECLARE @CrudeA DECIMAL(12,2) = ROUND(48000 + (RAND(CHECKSUM(NEWID())) * 5000), 2);
        DECLARE @DieselA DECIMAL(12,2) = ROUND(@CrudeA * (0.35 + (RAND(CHECKSUM(NEWID())) * 0.1)), 2); -- 35-45% of Crude
        DECLARE @PetrolA DECIMAL(12,2) = ROUND(@CrudeA * (0.40 + (RAND(CHECKSUM(NEWID())) * 0.1)), 2); -- 40-50% of Crude

        INSERT INTO Refinery_Production
        (RefineryName, ProductionDate, CrudeProcessed, DieselProduced, PetrolProduced, SulphurContent, EnergyConsumption)
        VALUES
        ('Refinery A', @Date, 
            @CrudeA, 
            @DieselA,
            @PetrolA,
            ROUND(1.0 + (RAND(CHECKSUM(NEWID())) * 0.5), 2),
            ROUND(1450 + (RAND(CHECKSUM(NEWID())) * 100), 2)
        );

        -- Refinery B
        DECLARE @CrudeB DECIMAL(12,2) = ROUND(47000 + (RAND(CHECKSUM(NEWID())) * 5000), 2);
        DECLARE @DieselB DECIMAL(12,2) = ROUND(@CrudeB * (0.35 + (RAND(CHECKSUM(NEWID())) * 0.1)), 2); -- 35-45% of Crude
        DECLARE @PetrolB DECIMAL(12,2) = ROUND(@CrudeB * (0.40 + (RAND(CHECKSUM(NEWID())) * 0.1)), 2); -- 40-50% of Crude

        INSERT INTO Refinery_Production
        (RefineryName, ProductionDate, CrudeProcessed, DieselProduced, PetrolProduced, SulphurContent, EnergyConsumption)
        VALUES
        ('Refinery B', @Date, 
            @CrudeB, 
            @DieselB,
            @PetrolB,
            ROUND(1.3 + (RAND(CHECKSUM(NEWID())) * 0.5), 2),
            ROUND(1400 + (RAND(CHECKSUM(NEWID())) * 100), 2)
        );

        SET @Date = DATEADD(DAY, 1, @Date);
    END;
END TRY
BEGIN CATCH
    SELECT 
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;