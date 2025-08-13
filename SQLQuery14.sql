-- Monthly summary by refinery
SELECT 
    RefineryName,
    SUM(CrudeProcessed) AS TotalCrudeProcessed,
    SUM(DieselProduced) AS TotalDieselProduced,
    SUM(PetrolProduced) AS TotalPetrolProduced,
    AVG(SulphurContent) AS AvgSulphurContent,
    SUM(EnergyConsumption) AS TotalEnergyConsumption,
    ROUND(SUM(DieselProduced + PetrolProduced) / SUM(CrudeProcessed) * 100, 2) AS YieldPercent
FROM Refinery_Production
WHERE ProductionDate BETWEEN '2025-07-01' AND '2025-07-31'
GROUP BY RefineryName;
-- Daily production trend
SELECT 
    ProductionDate,
    RefineryName,
    CrudeProcessed,
    DieselProduced,
    PetrolProduced,
    EnergyConsumption
FROM Refinery_Production
ORDER BY ProductionDate, RefineryName;

