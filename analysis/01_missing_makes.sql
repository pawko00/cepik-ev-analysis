-- =====================================================================================
-- Missing makes in CEPiK passenger cars
-- =====================================================================================

-- First, a simple ranking: which makes have the most electric cars registered in Poland?
SELECT
	MAKE,
	COUNT(*) AS CARS
FROM
	CEPIK.V_PASSENGER_CARS
GROUP BY
	MAKE
ORDER BY
	2 DESC
LIMIT
	15;

-- Interesting: the 8th "make" in the ranking is NULL - 7,451 cars (4.7%) have no make at all.
-- That's a data quality problem, so before going further I want to find out where it comes from.


-- This query shows models with no make, how many cars each of them has and what percent
-- of all cars with no make that is.
SELECT
	MODEL,
	COUNT(*) AS CARS,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS PERCENT
FROM
	CEPIK.V_PASSENGER_CARS
WHERE
	MAKE IS NULL
GROUP BY
	1
ORDER BY
	2 DESC;

-- The model name alone isn't enough to tell which brand made a car - different brands can
-- have a model with the same name, like "500".
-- Some cars don't even have a model: 305 cars are registered as '---'.
-- Our main problem is the empty make column, because the whole analysis is about brands.


-- Do the models with no make also show up somewhere WITH a make?
SELECT
	MODEL,
	MAKE,
	COUNT(*) AS CARS
FROM
	CEPIK.V_PASSENGER_CARS
WHERE
	MODEL IN (
		SELECT
			MODEL
		FROM
			CEPIK.V_PASSENGER_CARS
		WHERE
			MAKE IS NULL
	)
	AND MAKE IS NOT NULL
GROUP BY
	MODEL,
	MAKE
ORDER BY
	CARS DESC;

-- This shows which makes have a model that also appears without a make.
-- There are 1,601 FIAT 500s in our data, but that's not a reason to assume every "500" with
-- no make is a Fiat. The ones with no make have more power on average (91 kW vs 70 kW) and
-- only show up from 2023 - that's when Abarth started selling an electric 500.


-- How many different makes use the same model name?
SELECT
	MODEL,
	COUNT(DISTINCT MAKE) AS MAKES
FROM
	CEPIK.V_PASSENGER_CARS
GROUP BY
	MODEL
ORDER BY
	2 DESC;

SELECT DISTINCT
	MAKE
FROM
	CEPIK.V_PASSENGER_CARS
WHERE
	MODEL = '3';

-- There are 4 makes with a model called "3". Matching by model name alone would be risky.


-- Side note: cars converted by another company (e.g. for disabled passengers) have makes like
-- "RENAULT/CARPOL", where CARPOL is the company that did the conversion.
SELECT
	MAKE,
	COUNT(*) AS CARS
FROM
	CEPIK.V_PASSENGER_CARS
WHERE
	MAKE LIKE '%/%'
GROUP BY
	MAKE
ORDER BY
	2;

-- The order isn't consistent: it's "RENAULT/CARPOL" but "CMS AUTO/MERCEDES-BENZ", so a simple
-- rule like "take the part before the slash" wouldn't work. It's only 31 cars though,
-- so it doesn't change any results - the missing makes are the real problem.


-- The most common models with no make, with details that help to recognize the car.
SELECT
	MODEL,
	COUNT(*) AS CARS,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS PERCENT,
	ROUND(AVG(POWER_KW)) AS AVG_POWER_KW,
	ROUND(AVG(CURB_WEIGHT_KG)) AS AVG_MASS,
	MIN(REGISTRATION_YEAR) AS MIN_REG_YEAR
FROM
	CEPIK.V_PASSENGER_CARS
WHERE
	MAKE IS NULL
GROUP BY
	1
ORDER BY
	2 DESC
LIMIT
	40;

-- I took the 40 most common models with no make - together they cover 96.5% of these cars.
-- For each of them I checked which brand makes it, and whether the curb weight and the year
-- it showed up in our data match the real car. I didn't use power, because for EVs it's
-- inconsistent (OMODA 5 EV has 161 kW, OMODA5 EV has 67 kW, and both weigh 1,710 kg).
-- Sources for every decision are in docs/make_fix_sources.md
--
-- What I left as unknown, on purpose:
--   '---' (305 cars) - no model at all
--   500, 600E - both Fiat and Abarth sell these as EVs, can't tell which one it is
--   E5 - weight matches Omoda E5 and Jaecoo E5, but the name alone doesn't say which
--   ET5, ET, ES, N8 - short codes used by several Chinese brands
--
-- Result: 6,629 out of 7,451 cars (89%) got a make - see sql/02_make_fix.sql


-- Ranking with the fixed makes, only for 2026.
SELECT
	COALESCE(C.MAKE, F.MAKE, 'UNKNOWN') AS MAKE,
	COUNT(*) AS CARS
FROM
	CEPIK.V_PASSENGER_CARS C
	LEFT JOIN DW.MAKE_FIX F ON F.CEPIK_MODEL = C.MODEL
WHERE
	REGISTRATION_YEAR = 2026
GROUP BY
	1
ORDER BY
	CARS DESC
LIMIT
	15;

-- Top makes in 2026 (data until mid-October, so the year is not complete).
-- BYD is 4th and Leapmotor 11th - without fixing the missing makes, Leapmotor wouldn't even
-- show up here. Nissan dropped from 5th (all years) to 13th.
