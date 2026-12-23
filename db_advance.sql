/*Q2*/
SELECT
  f.flightno,
  al.airlinename
FROM flight f
LEFT JOIN airport ap
  ON f.`from` = ap.airport_id
LEFT JOIN airline al
  ON f.airline_id = al.airline_id
WHERE ap.iata = 'JFK';

/*Q3*/
SELECT
  f.flightno,
  de.name AS departure_airport,
  ar.name AS arrival_airport
FROM flight f
LEFT JOIN airport de
    ON f.`from` = de.airport_id
LEFT JOIN airport ar
    ON f.`to` = ar.airport_id;

/*Q4*/
SELECT
  pa.passenger_id,
  pa.firstname,
  pa.lastname
FROM passenger pa
LEFT JOIN booking b
  ON pa.passenger_id = b.passenger_id
WHERE b.passenger_id IS NULL;

/*Q5*/
SELECT
  al.airlinename,
  COUNT(apl.airplane_id) as apl_count
FROM airline al
INNER JOIN airplane apl
  ON al.airline_id = apl.airline_id
GROUP BY
  al.airline_id,
  al.airlinename
HAVING COUNT(apl.airplane_id) > 50
ORDER BY apl_count DESC;

/*Q6*/
SELECT
  f.flightno,
  SUM(b.price) as sum_price
FROM flight f
INNER JOIN booking b
  ON f.flight_id = b.flight_id
GROUP BY
  f.flight_id,
  f.flightno
ORDER BY sum_price DESC
limit 5;

/*Q7*/
SELECT
    f.flightno,
    CASE
        WHEN de.country = ar.country THEN '国内線'
        ELSE '国際線'
    END as flight_type
FROM flight f
INNER JOIN airport_geo de
    ON f.`from` = de.airport_id
INNER JOIN airport_geo ar
    ON f.`to` = ar.airport_id;

/*Q8*/
SELECT
  al.airlinename,
  AVG(b.price) as avg_price
FROM airline al
INNER JOIN flight f
  ON al.airline_id = f.airline_id
INNER JOIN booking b
  ON f.flight_id = b.flight_id
GROUP BY
  al.airline_id,
  al.airlinename
HAVING AVG(b.price) > 250.00;

/*Q9*/
SELECT DISTINCT
  al.airlinename
FROM airline al
INNER JOIN flight f
  ON al.airline_id = f.airline_id
INNER JOIN airport_geo ag
  ON f.`from` = ag.airport_id
WHERE ag.country = 'Japan';

/*Q10*/
SELECT
  ap.name,
  COUNT(DISTINCT de.flight_id) as departure_count,
  COUNT(DISTINCT ar.flight_id) as arrival_count
FROM airport ap
LEFT JOIN flight de
  ON ap.airport_id = de.`from`
LEFT JOIN flight ar
  ON ap.airport_id = ar.`to`
GROUP BY
  ap.airport_id,
  ap.name;

/*Q11*/
SELECT
    al.airlinename,
    SUM(
        CASE
            WHEN dep.country = arr.country THEN 1
            ELSE 0
        END
    ) AS domestic_count,
    SUM(
        CASE
            WHEN dep.country <> arr.country THEN 1
            ELSE 0
        END
    ) AS international_count
FROM airline AS al
INNER JOIN flight AS f
  ON al.airline_id = f.airline_id
INNER JOIN airport_geo AS dep
  ON f.`from` = dep.airport_id
INNER JOIN airport_geo AS arr
  ON f.`to` = arr.airport_id
GROUP BY
  al.airline_id,
  al.airlinename
ORDER BY international_count DESC;
