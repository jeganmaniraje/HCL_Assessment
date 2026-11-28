-- Question 33: Update Flight Status
-- Change the status to Delayed for all flights whose source city is either Chennai or Coimbatore and whose current status is Scheduled.

UPDATE flights
SET status = 'Delayed'
WHERE source_city IN ('Chennai', 'Coimbatore')
  AND status = 'Scheduled';
