-- W1
SELECT members.membership, COUNT(trips.trip_id) AS count, ROUND(SUM(trips.cost),2) FROM members JOIN trips ON members.member_id = trips.member_id GROUP BY membership ORDER BY count DESC;
-- W2
SELECT members.first_name, members.last_name, COUNT(trips.trip_id) AS count FROM members JOIN trips ON members.member_id = trips.member_id GROUP BY members.member_id HAVING count > 10 ORDER BY count DESC, members.last_name ASC;
-- W3
SELECT trips.trip_id, members.last_name, stations.name, trips.duration_mins FROM trips JOIN members ON trips.member_id = members.member_id JOIN stations ON stations.station_id = trips.start_station WHERE trips.duration_mins > 60 GROUP BY trips.trip_id ORDER BY duration_mins DESC;
-- W4
SELECT stations.name, COUNT(trips.start_station) FROM stations JOIN trips ON trips.start_station = stations.station_id  WHERE start_time LIKE '2026-11-%' GROUP BY start_station HAVING count(trips.start_station) > 5 ORDER BY COUNT(trips.start_station) DESC, name ASC;
-- W5
SELECT members.last_name, ROUND(SUM(trips.cost),2)AS total  FROM members JOIN trips ON members.member_id = trips.member_id JOIN bikes ON bikes.bike_id = trips.bike_id WHERE bikes.bike_type = 'electric' GROUP BY members.member_id HAVING total > 50 AND bikes.bike_type = 'electric' ORDER BY total DESC;