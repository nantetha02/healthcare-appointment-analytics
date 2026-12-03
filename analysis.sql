USE hospital_analytics;

-- Query 1: Overall no-show rate
SELECT
  COUNT(*) AS total_appointments,
  SUM(NoShowFlag) AS no_shows,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments;

-- Query 2: No-show rate by weekday
SELECT
  Weekday,
  COUNT(*) AS total_appointments,
  SUM(NoShowFlag) AS no_shows,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments
GROUP BY Weekday
ORDER BY no_show_percent DESC;

-- Query 3: No-show rate by age group
SELECT
  AgeGroup,
  COUNT(*) AS total_appointments,
  SUM(NoShowFlag) AS no_shows,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments
GROUP BY AgeGroup
ORDER BY no_show_percent DESC;

-- Query 4: No-show rate by SMS reminder
SELECT
  SMS_received,
  COUNT(*) AS total_appointments,
  SUM(NoShowFlag) AS no_shows,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments
GROUP BY SMS_received;

-- Query 5: No-show rate by waiting time
SELECT
  WaitingBucket,
  COUNT(*) AS total_appointments,
  SUM(NoShowFlag) AS no_shows,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments
GROUP BY WaitingBucket
ORDER BY no_show_percent;

-- Query 6: SMS effect within each waiting bucket
SELECT
  WaitingBucket,
  SMS_received,
  COUNT(*) AS total_appointments,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments
GROUP BY WaitingBucket, SMS_received
ORDER BY WaitingBucket, SMS_received;

-- Query 7: Neighbourhoods with highest no-show rates (500+ appointments)
SELECT
  Neighbourhood,
  COUNT(*) AS total_appointments,
  SUM(NoShowFlag) AS no_shows,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments
GROUP BY Neighbourhood
HAVING COUNT(*) >= 500
ORDER BY no_show_percent DESC
LIMIT 10;

-- Query 8: Hypertension and diabetes
SELECT 'Hypertension' AS condition_name, Hypertension AS has_condition,
  COUNT(*) AS total_appointments,
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2) AS no_show_percent
FROM appointments GROUP BY Hypertension
UNION ALL
SELECT 'Diabetes', Diabetes,
  COUNT(*),
  ROUND(100 * SUM(NoShowFlag) / COUNT(*), 2)
FROM appointments GROUP BY Diabetes;