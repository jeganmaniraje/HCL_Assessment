-- Question 26: Correct Patient Contact Number
-- Update the contact number of patient 1003 to 9876543212.

UPDATE patients
SET contact_number = '9876543212'
WHERE patient_id = 1003;
