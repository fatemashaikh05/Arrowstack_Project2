-- ARROWSTACK PROJECT 2
-- SCRIPT 05: PRIORITY-WISE SLA ANALYSIS
-- Main table: support_tickets_final

USE OperationsSLA;

-- 1. Ticket volume and SLA performance by priority
SELECT Priority, COUNT(*) AS Total_Tickets,
SUM(Status = 'Resolved') AS Resolved_Tickets,
SUM(Status IN ('Open', 'Pending')) AS Unresolved_Tickets,
SUM(SLA_Status = 'Within SLA') AS Within_SLA,
SUM(SLA_Status = 'Breached') AS SLA_Breached,
ROUND(100.0 * SUM(SLA_Status = 'Breached') / NULLIF(SUM(Status = 'Resolved'), 0), 2) AS Breach_Rate_Percent,
ROUND(100.0 * SUM(SLA_Status = 'Within SLA') / NULLIF(SUM(Status = 'Resolved'), 0), 2) AS SLA_Compliance_Percent
FROM support_tickets_final
GROUP BY Priority
ORDER BY Breach_Rate_Percent DESC;


-- 2. Average resolution time by priority
SELECT Priority, COUNT(*) AS Resolved_Tickets, ROUND(AVG(Resolution_Time_Hours), 2)
AS Average_Resolution_Hours
FROM support_tickets_final
WHERE Status = 'Resolved'
GROUP BY Priority
ORDER BY Average_Resolution_Hours DESC;


-- 3. Unresolved tickets by priority
SELECT Priority, COUNT(*) AS Unresolved_Tickets
FROM support_tickets_final
WHERE Status IN ('Open', 'Pending')
GROUP BY Priority
ORDER BY Unresolved_Tickets DESC;
