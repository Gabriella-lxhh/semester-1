-- W1
SELECT m.membership, COUNT(*) AS n, ROUND(SUM(trips.cost), 2)
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY n DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS n
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY m.member_id, m.first_name, m.last_name
Having COUNT(*) > 10
ORDER BY n DESC, m.last_name;

-- W3
SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station_id = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4
SELECT s.name, COUNT(*) AS n
FROM stations s JOIN trips t
ON s.station_id = t.start_station_id
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id, s.name
HAVING COUNT(*) > 5
ORDER BY n DESC, s.name;

-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total_spent
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING SUM(t.cost) > 50
ORDER BY SUM(t.cost) DESC;