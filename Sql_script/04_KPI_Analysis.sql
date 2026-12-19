-- ARROWSTACK PROJECT 2
-- SCRIPT 04: KPI ANALYSIS
-- Main table: support_tickets_final

USE OperationsSLA;

-- 1. Overall Operations KPIs
SELECT COUNT(*) AS Total_Tickets, SUM(Status = 'Resolved') AS Resolved_Tickets,
SUM(Status IN ('Open', 'Pending')) AS Unresolved_Tickets,
ROUND(100.0 * SUM(Status = 'Resolved') / COUNT(*),2) AS Resolution_Rate_Percent,
SUM(SLA_Status = 'Within SLA') AS Within_SLA,
SUM(SLA_Status = 'Breached') AS SLA_Breached,
ROUND(100.0 * SUM(SLA_Status = 'Within SLA') / NULLIF(SUM(Status = 'Resolved'), 0), 2) AS SLA_Compliance_Percent,
ROUND(100.0 * SUM(SLA_Status = 'Breached') / NULLIF(SUM(Status = 'Resolved'), 0), 2) AS SLA_Breach_Rate_Percent
FROM support_tickets_final;


-- 2. Average Resolution Time
SELECT ROUND(AVG(Resolution_Time_Hours), 2) AS Average_Resolution_Hours
FROM support_tickets_final
WHERE Status = 'Resolved';


-- 3. Average Resolution Time by Priority
SELECT Priority, COUNT(*) AS Resolved_Tickets, ROUND(AVG(Resolution_Time_Hours), 2)
AS Average_Resolution_Hours
FROM support_tickets_final
WHERE Status = 'Resolved'
GROUP BY Priority
ORDER BY Average_Resolution_Hours DESC;
