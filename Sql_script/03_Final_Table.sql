-- ARROWSTACK PROJECT 2
-- SCRIPT 03: FINAL TABLE PREPARATION
-- Main table: support_tickets_final

USE OperationsSLA;

-- 1. Verify final table structure
DESCRIBE support_tickets_final;

-- 2. Verify total records
SELECT COUNT(*) AS Total_Records FROM support_tickets_final;

-- 3. Verify ticket status distribution
SELECT Status,COUNT(*) AS Ticket_Count FROM support_tickets_final
GROUP BY Status;

-- 4. Verify SLA status distribution
SELECT SLA_Status, COUNT(*) AS Ticket_Count
FROM support_tickets_final GROUP BY SLA_Status;

-- 5. Preview final analysis dataset
SELECT * FROM support_tickets_final ORDER BY Ticket_ID
LIMIT 20;

-- 6. Check resolution time values
SELECT
    MIN(Resolution_Time_Hours) AS Minimum_Resolution_Hours,
    ROUND(AVG(Resolution_Time_Hours), 2) AS Average_Resolution_Hours,
    MAX(Resolution_Time_Hours) AS Maximum_Resolution_Hours
FROM support_tickets_final
WHERE Status = 'Resolved';