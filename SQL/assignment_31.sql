-- Question 31: Update Library Book Availability
-- Update available_copies to 5 for all books belonging to either the Programming or Database category.

UPDATE books
SET available_copies = 5
WHERE category IN ('Programming', 'Database');
