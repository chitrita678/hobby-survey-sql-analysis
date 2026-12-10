-- Query 1: View all rows
SELECT * FROM survey_results;

-- Query 2: India data only
SELECT hobby_name, participants, percentage
FROM survey_results
WHERE region = 'India';

-- Query 3: Top hobbies in India, sorted by percentage
SELECT hobby_name, percentage
FROM survey_results
WHERE region = 'India'
ORDER BY percentage DESC;

-- Query 4: US hobbies above 50%
SELECT hobby_name, percentage
FROM survey_results
WHERE region = 'US' AND percentage > 50;

-- Query 5: Find rows with missing data (NULL)
SELECT hobby_name, region, basis
FROM survey_results
WHERE percentage IS NULL;

-- Query 6: Show each hobby with its category name
SELECT c.category_name, s.hobby_name, s.region, s.percentage
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id;

-- Query 7: Outdoor/Fitness hobbies in India only
SELECT c.category_name, s.hobby_name, s.percentage
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id
WHERE s.region = 'India' AND c.category_name = 'Outdoor/Fitness';

-- Query 8: India hobbies sorted by category, then by percentage
SELECT c.category_name, s.hobby_name, s.percentage
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id
WHERE s.region = 'India'
ORDER BY c.category_name, s.percentage DESC;

-- Query 9: Hobbies with missing data, with their category
SELECT c.category_name, s.hobby_name, s.region
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id
WHERE s.percentage IS NULL;

-- Query 10: LEFT JOIN - check every category has India data
SELECT c.category_name, s.hobby_name, s.percentage
FROM categories c
LEFT JOIN survey_results s
  ON c.category_id = s.category_id AND s.region = 'India';

USE hobby_survey;

-- Query 11: Number of hobby rows per region
SELECT region, COUNT(*) AS total_hobbies
FROM survey_results
GROUP BY region;

-- Query 12: Average percentage by category (India)
SELECT c.category_name, AVG(s.percentage) AS avg_percentage
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id
WHERE s.region = 'India'
GROUP BY c.category_name;

-- Query 13: Average percentage by category (US)
SELECT c.category_name, AVG(s.percentage) AS avg_percentage
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id
WHERE s.region = 'US'
GROUP BY c.category_name;

-- Query 14: India vs US average by category, side by side
SELECT c.category_name,
       AVG(CASE WHEN s.region = 'India' THEN s.percentage END) AS india_avg,
       AVG(CASE WHEN s.region = 'US' THEN s.percentage END) AS us_avg
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id
GROUP BY c.category_name;

-- Query 15: Categories with at least 4 hobby rows (HAVING filter)
SELECT c.category_name, COUNT(*) AS hobby_rows
FROM survey_results s
JOIN categories c ON s.category_id = c.category_id
GROUP BY c.category_name
HAVING COUNT(*) >= 4;

-- Query 16: COUNT - total rows vs rows with data
SELECT COUNT(*) AS total_rows,
       COUNT(percentage) AS rows_with_data
FROM survey_results;

-- Query 17: SUM - total participants in India
SELECT SUM(participants) AS india_total_participants
FROM survey_results
WHERE region = 'India';

-- Query 18: AVG - overall average percentage in India
SELECT AVG(percentage) AS india_avg_percentage
FROM survey_results
WHERE region = 'India';

-- Query 19: MIN and MAX - lowest and highest percentage in India
SELECT MIN(percentage) AS lowest,
       MAX(percentage) AS highest
FROM survey_results
WHERE region = 'India';

-- Query 20: All aggregates by region
SELECT region,
       COUNT(*) AS total_rows,
       AVG(percentage) AS avg_pct,
       MIN(percentage) AS min_pct,
       MAX(percentage) AS max_pct
FROM survey_results
GROUP BY region;


-- Query 21: DISTINCT - list the regions in the data
SELECT DISTINCT region FROM survey_results;

-- Query 22: DISTINCT - list the basis types used
SELECT DISTINCT basis FROM survey_results;

-- Query 23: LIMIT - top 3 hobbies in India
SELECT hobby_name, percentage
FROM survey_results
WHERE region = 'India'
ORDER BY percentage DESC
LIMIT 3;

-- Query 24: LIMIT - top 3 hobbies in the US
SELECT hobby_name, percentage
FROM survey_results
WHERE region = 'US'
ORDER BY percentage DESC
LIMIT 3;

-- Query 25: LIMIT with OFFSET - 2nd and 3rd hobby in India
SELECT hobby_name, percentage
FROM survey_results
WHERE region = 'India'
ORDER BY percentage DESC
LIMIT 2 OFFSET 1;

-- Query 26: Create a backup table and copy the data
-- (run once; use TRUNCATE TABLE survey_backup first if you need to rerun)
CREATE TABLE survey_backup LIKE survey_results;
INSERT INTO survey_backup SELECT * FROM survey_results;

-- Query 27: Verify the backup copy
SELECT COUNT(*) AS backup_rows FROM survey_backup;

-- Query 28: UPDATE - change Chess percentage in the backup only
UPDATE survey_backup
SET percentage = 16.0
WHERE result_id = 5;

-- Query 29: Verify the update
SELECT result_id, hobby_name, percentage
FROM survey_backup
WHERE result_id = 5;

-- Query 30: DELETE - remove the India "Making Music" row from the backup only
DELETE FROM survey_backup
WHERE result_id = 14;

SELECT COUNT(*) AS rows_after_delete FROM survey_backup;