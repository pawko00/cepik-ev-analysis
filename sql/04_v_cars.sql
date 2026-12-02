--- in this file we are going to create a view that will provide us clean data about our cars, with no doubled columns because of joins 
--- and also we will add a dim_make info into our view, so we have everything we need at this moment in one view

---worth pointing:
---1) "unknown" brand value comes from cars, that were hard to map, and their count(*) was too small to invest time in it, there is less than 0.7% cars with this brand name
---2) BRAND columns comes from few actions from past:
--- 2.1 at first we created table(make_fix) to map cars with no make based on their model,
--- 2.2 later we realized we need more specific info about brands, so we created DIM_MAKE table that provides us info about car brand - their origin country and country of their capital

DROP VIEW IF EXISTS dw.V_CARS;
CREATE VIEW dw.V_CARS AS (
	SELECT
		PC.ID,
		COALESCE(MTB.BRAND, 'UNKNOWN') AS BRAND,
		PC.MAKE,
		PC.MODEL,
		VOIVODESHIP,
		COUNTY,
		BRAND_COUNTRY,
		OWNER_COUNTRY,
		OWNER_GROUP,
		PRODUCTION_YEAR,
		REGISTRATION_DATE_PL,
		FIRST_REGISTRATION_DATE,
		DEREGISTRATION_DATE,
		REGISTRATION_YEAR,
		REGISTRATION_MONTH,
		API_VOIVODESHIP_CODE,
		POWER_KW,
		CURB_WEIGHT_KG,
		SEATS,  
		MUNICIPALITY,
		DEREGISTRATION_REASON,
		IS_NEW,
		IS_IMPORTED,
		ORIGIN
	FROM
		CEPIK.V_PASSENGER_CARS PC
		LEFT JOIN DW.MAKE_FIX MF ON PC.MODEL = MF.CEPIK_MODEL
		LEFT JOIN DW.MAKE_TO_BRAND MTB ON COALESCE(PC.MAKE, MF.MAKE) = MTB.CEPIK_MAKE
		LEFT JOIN DW.DIM_MAKE DM ON DM.BRAND = MTB.BRAND
);


DO $$
DECLARE
	n_view int;
	n_source int;
	n_unknown int;
BEGIN
	select count(*) into n_view from dw.v_cars;
	select count(*) into n_source from cepik.v_passenger_cars;
	select count(*) into n_unknown from dw.v_cars where brand = 'UNKNOWN';
	if n_view != n_source then
		RAISE EXCEPTION 'Liczba aut w widoku (%) różni się od liczby aut w źródle (%)!', n_view, n_source;
	END if;
	if n_unknown != 822 then
		RAISE INFO 'Liczba aut o marce "UNKNOWN" uległa zmianie! Aktualna ilość: %', n_unknown;
	END if;
	RAISE INFO 'Aut w widoku: %, w tym o nieznanej marce: %', n_view, n_unknown;
END $$;
