-- ARROWSTACK PROJECT 2
-- SCRIPT 02: DATA VALIDATION
-- Main table: support_tickets_final

USE OperationsSLA;

-- 1. Total records
SELECT COUNT(*) AS Total_Records
FROM support_tickets_final;

-- 2. Duplicate Ticket IDs
SELECT Ticket_ID, COUNT(*) AS Duplicate_Count
FROM support_tickets_final
GROUP BY Ticket_ID
HAVING COUNT(*) > 1;

-- 3. Missing important fields
SELECT
    SUM(Ticket_ID IS NULL) AS Missing_Ticket_ID,
    SUM(Customer_ID IS NULL) AS Missing_Customer_ID,
    SUM(Created_Date IS NULL OR Created_Date = '') AS Missing_Created_Date,
    SUM(First_Response_Date IS NULL OR First_Response_Date = '') AS Missing_Response_Date,
    SUM(Resolved_Date IS NULL OR Resolved_Date = '') AS Missing_Resolved_Date
FROM support_tickets_final;

-- 4. Status distribution
SELECT Status, COUNT(*) AS Ticket_Count
FROM support_tickets_final
GROUP BY Status;

-- 5. Status and resolution date validation
SELECT COUNT(*) AS Status_Date_Errors
FROM support_tickets_final
WHERE
    (Status = 'Resolved' AND (Resolved_Date IS NULL OR Resolved_Date = ''))
    OR
    (Status IN ('Open', 'Pending') AND Resolved_Date IS NOT NULL AND Resolved_Date <> '');

-- 6. Response date anomalies
SELECT COUNT(*) AS Response_Date_Anomalies
FROM support_tickets_final
WHERE Status = 'Resolved'
AND STR_TO_DATE(First_Response_Date, '%d-%m-%Y %H:%i')
    > STR_TO_DATE(Resolved_Date, '%d-%m-%Y %H:%i');

-- 7. SLA status distribution
SELECT SLA_Status, COUNT(*) AS Ticket_Count
FROM support_tickets_final
GROUP BY SLA_Status;

-- 8. Missing SLA hours
SELECT COUNT(*) AS Missing_SLA_Hours
FROM support_tickets_final
WHERE SLA_Hours IS NULL;
