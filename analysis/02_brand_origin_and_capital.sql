--- one of the points i want to discuss across my analysis is: Battle of the brands: Tesla vs. Chinese makes.
--- in our data there is only make column, so for every brand we have to do brand-origin country mapping.
--- but the next challenge is: what actually makes car "chinese make"? For example, volvo (know as sweedish luxury car brand) is owned by
--- Zhejiang Geely Holding Group - chinese group. 
--- so i think its a good approach to describe a brand with two columns: brand_origin, and brand_capital. Then everybody 
--- can decide what makes car "chinese" for him. 
SELECT
	COALESCE(C.MAKE, D.MAKE, 'unknown') AS BRAND,
	COUNT(*),
	(ROW_NUMBER() OVER (ORDER BY COUNT(*) DESC))
FROM
	CEPIK.V_PASSENGER_CARS C
	LEFT JOIN DW.MAKE_FIX D ON C.MODEL = D.CEPIK_MODEL
WHERE
	COALESCE(C.MAKE, D.MAKE) IS NOT NULL
GROUP BY
	1
ORDER BY
	2 DESC

--- so, lets create a mapping for those 90 brands.
--- also, there are values in brand column like 'carpol/mercedes benz' etc. those brands adapt cars into specific actions/specific goals
--- for example they adapt mercedes bus into the bus that can transport people. 
--- so we will use producer brand in our analysis.

SELECT
	COALESCE(C.MAKE, D.MAKE) AS BRAND,
	COUNT(*)
FROM
	CEPIK.V_PASSENGER_CARS C
	LEFT JOIN DW.MAKE_FIX D ON C.MODEL = D.CEPIK_MODEL
WHERE
	COALESCE(C.MAKE, D.MAKE) like '%/%'
GROUP BY
	1

--- note that there is also inconsistency in data input, because for every brand except mercedes adapter-brand is typed after/ so we have to keep 
--- it in mind if u want to create a mapping script. i will do it manually


