-- Arrowstack Project 2
-- Script 01: Final Dataset Verification
-- Database: OperationsSLA
-- Main analysis table: support_tickets_final

USE OperationsSLA;

-- Check available tables
SHOW TABLES;

-- Check final table structure
DESCRIBE support_tickets_final;

-- Verify total records
SELECT COUNT(*) AS Total_Records FROM support_tickets_final;

-- Check ticket status distribution
SELECT Status,COUNT(*) AS Ticket_Count
FROM support_tickets_final
GROUP BY Status;

-- Preview the final dataset
SELECT * FROM support_tickets_final LIMIT 10;