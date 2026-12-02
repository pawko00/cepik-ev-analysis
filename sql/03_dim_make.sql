--- one of the points i want to discuss in my analysis is: battle of the brands - tesla vs chinese makes.
--- cepik only has a make column, so i have to add the country of every brand myself.
--- but what actually makes a car "chinese"? volvo is known as a swedish brand, but it's owned by
--- zhejiang geely holding group - a chinese group.
--- so i describe every brand with two columns: brand_country (where the brand comes from) and
--- owner_country (where the group that owns it today comes from). then everybody can decide what
--- makes a car "chinese" for him - brand_country = 'CN' for the new chinese brands, or
--- owner_country = 'CN' if u also want volvo, polestar, lotus, mg and smart.
--- owner_group is the group itself, it's null when the company doesn't exist anymore.

--- i use two tables. dim_make has one row per brand with its countries and owner.
--- make_to_brand says which brand every make from cepik is. i need it because the same brand
--- is written in different ways in cepik (TESLA and TESLA MOTORS, RENAULT and RENAULT/CARPOL),
--- and this way the country of a brand is written only once.

--- ownership is how it looks in 2026, also for older cars. so a smart from 2018 counts as
--- chinese capital, even tho back then it belonged only to mercedes.

--- decisions i had to make:
--- stellantis is registered in the netherlands, so owner_country for its brands is NL.
--- smart is 50:50 mercedes and geely since 2020, so on paper its a tie. i chose CN, because the
--- company is based in china and all cars are built there.
--- the biggest shareholder of lucid is the saudi fund PIF, so owner_country is SA.
--- mg and maxus both belong to chinese SAIC, but mg is a british brand.
--- brands like carpol, cms auto or allied vehicles only adapt cars (for example for wheelchairs),
--- so i use the brand of the car they started with.
--- profitrailer has models A290 and A390 and the curb weights match alpine. somebody registered
--- 56 alpines under a wrong make.
--- mercus is a polish bus builder. 5 of its 6 cars are mercedes evito, so i map it to mercedes.
--- the 6th one is a vw crafter, but its 1 car so i accept that.
--- moram has zhidou microcars (ZD, D2S).
--- sources for all of this are in docs/dim_make_sources.md

--- this file needs cepik.v_passenger_cars (load_postgres.py) and dw.make_fix (02_make_fix.sql)

CREATE SCHEMA IF NOT EXISTS dw;

--- make_to_brand first, because it points to dim_make
DROP TABLE IF EXISTS dw.make_to_brand CASCADE;
DROP TABLE IF EXISTS dw.dim_make CASCADE;

CREATE TABLE dw.dim_make (
	brand text PRIMARY KEY,
	brand_country char(2) NOT NULL,
	owner_country char(2) NOT NULL,
	owner_group text
);

CREATE TABLE dw.make_to_brand (
	cepik_make text PRIMARY KEY,
	brand text NOT NULL REFERENCES dw.dim_make
);


INSERT INTO dw.dim_make (brand, brand_country, owner_country, owner_group) VALUES
	--- volkswagen group
	('VOLKSWAGEN',      'DE', 'DE', 'Volkswagen Group'),
	('AUDI',            'DE', 'DE', 'Volkswagen Group'),
	('SKODA',           'CZ', 'DE', 'Volkswagen Group'),
	('SEAT',            'ES', 'DE', 'Volkswagen Group'),
	('CUPRA',           'ES', 'DE', 'Volkswagen Group'),
	('PORSCHE',         'DE', 'DE', 'Volkswagen Group'),
	('BENTLEY',         'GB', 'DE', 'Volkswagen Group'),
	('MAN',             'DE', 'DE', 'Volkswagen Group'),     --- thru traton
	--- bmw group
	('BMW',             'DE', 'DE', 'BMW Group'),
	('MINI',            'GB', 'DE', 'BMW Group'),
	('ROLLS-ROYCE',     'GB', 'DE', 'BMW Group'),
	--- mercedes
	('MERCEDES-BENZ',   'DE', 'DE', 'Mercedes-Benz Group'),
	('SMART',           'DE', 'CN', 'smart Automobile (Mercedes-Benz Group / Geely 50:50)'),
	--- stellantis
	('PEUGEOT',         'FR', 'NL', 'Stellantis'),
	('CITROEN',         'FR', 'NL', 'Stellantis'),
	('DS',              'FR', 'NL', 'Stellantis'),
	('OPEL',            'DE', 'NL', 'Stellantis'),
	('VAUXHALL',        'GB', 'NL', 'Stellantis'),
	('FIAT',            'IT', 'NL', 'Stellantis'),
	('ALFA ROMEO',      'IT', 'NL', 'Stellantis'),
	('LANCIA',          'IT', 'NL', 'Stellantis'),
	('MASERATI',        'IT', 'NL', 'Stellantis'),
	('JEEP',            'US', 'NL', 'Stellantis'),
	('DODGE',           'US', 'NL', 'Stellantis'),
	('CHRYSLER',        'US', 'NL', 'Stellantis'),
	--- renault group
	('RENAULT',         'FR', 'FR', 'Renault Group'),
	('DACIA',           'RO', 'FR', 'Renault Group'),
	('ALPINE',          'FR', 'FR', 'Renault Group'),
	--- hyundai
	('HYUNDAI',         'KR', 'KR', 'Hyundai Motor Group'),
	('KIA',             'KR', 'KR', 'Hyundai Motor Group'),
	--- japan
	('TOYOTA',          'JP', 'JP', 'Toyota'),
	('LEXUS',           'JP', 'JP', 'Toyota'),
	('NISSAN',          'JP', 'JP', 'Nissan'),
	('MITSUBISHI',      'JP', 'JP', 'Mitsubishi Motors'),
	('MAZDA',           'JP', 'JP', 'Mazda'),
	('HONDA',           'JP', 'JP', 'Honda'),
	('SUBARU',          'JP', 'JP', 'Subaru'),
	('SUZUKI',          'JP', 'JP', 'Suzuki'),
	--- usa
	('TESLA',           'US', 'US', 'Tesla'),
	('FORD',            'US', 'US', 'Ford'),
	('CHEVROLET',       'US', 'US', 'General Motors'),
	('CADILLAC',        'US', 'US', 'General Motors'),
	('GMC',             'US', 'US', 'General Motors'),
	('BUICK',           'US', 'US', 'General Motors'),
	('LUCID',           'US', 'SA', 'Lucid Group (PIF)'),
	('FISKER',          'US', 'US', NULL),                   --- bankrupt in 2024
	--- geely
	('GEELY',           'CN', 'CN', 'Geely Holding'),
	('VOLVO',           'SE', 'CN', 'Geely Holding'),
	('POLESTAR',        'SE', 'CN', 'Geely Holding'),
	('LOTUS',           'GB', 'CN', 'Geely Holding'),
	--- saic
	('MG',              'GB', 'CN', 'SAIC Motor'),
	('MAXUS',           'CN', 'CN', 'SAIC Motor'),
	('WULING',          'CN', 'CN', 'SAIC-GM-Wuling'),
	--- chery
	('CHERY',           'CN', 'CN', 'Chery'),
	('OMODA',           'CN', 'CN', 'Chery'),
	('JAECOO',          'CN', 'CN', 'Chery'),
	--- other chinese
	('BYD',             'CN', 'CN', 'BYD'),
	('LEAPMOTOR',       'CN', 'CN', 'Leapmotor'),            --- stellantis has ~21%, but its not control
	('XPENG',           'CN', 'CN', 'XPeng'),
	('GAC',             'CN', 'CN', 'GAC Group'),
	('XIAOMI',          'CN', 'CN', 'Xiaomi'),
	('DONGFENG',        'CN', 'CN', 'Dongfeng Motor'),
	('DFSK',            'CN', 'CN', 'Dongfeng Sokon'),
	('HONGQI',          'CN', 'CN', 'FAW Group'),
	('CHANGAN',         'CN', 'CN', 'Changan Automobile'),
	('JAC',             'CN', 'CN', 'JAC Group'),
	('GREAT WALL',      'CN', 'CN', 'Great Wall Motor'),
	('AIWAYS',          'CN', 'CN', 'Aiways'),
	('ZHIDOU',          'CN', 'CN', NULL),                   --- couldnt find who owns it now
	('JIAYUAN',         'CN', 'CN', NULL),                   --- small microcar maker
	--- rest
	('JAGUAR',          'GB', 'IN', 'Tata Motors'),
	('SSANGYONG',       'KR', 'KR', 'KG Group'),             --- now called KGM
	('REVA',            'IN', 'IN', 'Mahindra'),
	('E.GO',            'DE', 'DE', NULL),                   --- liquidated in 2024
	('THINK',           'NO', 'NO', NULL),                   --- doesnt exist anymore
	('MIA',             'FR', 'DE', NULL),                   --- doesnt exist since 2014, owner was german
	('COURB',           'FR', 'FR', NULL),                   --- doesnt exist since 2015
	('EL-TRANS',        'DK', 'DK', NULL);                   --- made the mini-el, doesnt exist anymore


INSERT INTO dw.make_to_brand (cepik_make, brand) VALUES
	--- same name in cepik and in dim_make
	('TESLA', 'TESLA'), ('BMW', 'BMW'), ('MERCEDES-BENZ', 'MERCEDES-BENZ'), ('AUDI', 'AUDI'),
	('NISSAN', 'NISSAN'), ('KIA', 'KIA'), ('VOLKSWAGEN', 'VOLKSWAGEN'), ('HYUNDAI', 'HYUNDAI'),
	('RENAULT', 'RENAULT'), ('BYD', 'BYD'), ('FORD', 'FORD'), ('SKODA', 'SKODA'),
	('CITROEN', 'CITROEN'), ('OPEL', 'OPEL'), ('PEUGEOT', 'PEUGEOT'), ('VOLVO', 'VOLVO'),
	('MINI', 'MINI'), ('FIAT', 'FIAT'), ('DACIA', 'DACIA'), ('LEAPMOTOR', 'LEAPMOTOR'),
	('TOYOTA', 'TOYOTA'), ('PORSCHE', 'PORSCHE'), ('MAZDA', 'MAZDA'), ('MG', 'MG'),
	('CUPRA', 'CUPRA'), ('SMART', 'SMART'), ('JEEP', 'JEEP'), ('LEXUS', 'LEXUS'),
	('OMODA', 'OMODA'), ('GEELY', 'GEELY'), ('XPENG', 'XPENG'), ('JAGUAR', 'JAGUAR'),
	('GAC', 'GAC'), ('ALFA ROMEO', 'ALFA ROMEO'), ('MITSUBISHI', 'MITSUBISHI'), ('DFSK', 'DFSK'),
	('POLESTAR', 'POLESTAR'), ('CHEVROLET', 'CHEVROLET'), ('JAECOO', 'JAECOO'), ('HONDA', 'HONDA'),
	('SUBARU', 'SUBARU'), ('DONGFENG', 'DONGFENG'), ('SSANGYONG', 'SSANGYONG'), ('DS', 'DS'),
	('MAXUS', 'MAXUS'), ('XIAOMI', 'XIAOMI'), ('SUZUKI', 'SUZUKI'), ('LUCID', 'LUCID'),
	('MAN', 'MAN'), ('SEAT', 'SEAT'), ('ROLLS-ROYCE', 'ROLLS-ROYCE'), ('E.GO', 'E.GO'),
	('THINK', 'THINK'), ('FISKER', 'FISKER'), ('AIWAYS', 'AIWAYS'), ('HONGQI', 'HONGQI'),
	('LOTUS', 'LOTUS'), ('CHANGAN', 'CHANGAN'), ('JAC', 'JAC'), ('MIA', 'MIA'),
	('CADILLAC', 'CADILLAC'), ('MASERATI', 'MASERATI'), ('DODGE', 'DODGE'), ('VAUXHALL', 'VAUXHALL'),
	('GMC', 'GMC'), ('CHERY', 'CHERY'), ('WULING', 'WULING'), ('JIAYUAN', 'JIAYUAN'),
	('LANCIA', 'LANCIA'), ('EL-TRANS', 'EL-TRANS'), ('REVA', 'REVA'), ('BUICK', 'BUICK'),
	('CHRYSLER', 'CHRYSLER'), ('BENTLEY', 'BENTLEY'),
	--- same brand, but written differently
	('TESLA MOTORS',                'TESLA'),
	('BMW I',                       'BMW'),           --- i3 and i3s
	('MERCEDES-AMG',                'MERCEDES-BENZ'),
	('GREAT WALL COMPANY LIMITED',  'GREAT WALL'),    --- ora funky cat
	--- companies that adapt cars, so i take the brand of the car they started with
	('CMS AUTO/MERCEDES-BENZ',      'MERCEDES-BENZ'), --- evito tourer
	('MERCUS',                      'MERCEDES-BENZ'), --- evito, plus 1 vw crafter
	('RENAULT/CARPOL',              'RENAULT'),
	('PEUGEOT/CARPOL',              'PEUGEOT'),
	('OPEL/CARPOL',                 'OPEL'),
	('ALLIED VEHICLES LTD',         'PEUGEOT'),       --- ehorizon is a peugeot e-rifter
	('FORD-CNG-TECHNIK',            'FORD'),          --- focus electric
	('FORD/AUTO GALERIA',           'FORD'),          --- tourneo custom
	('MICRO-VETT',                  'FIAT'),          --- fiorino elettrico
	--- wrong make, i found the brand by the model
	('PROFITRAILER',                'ALPINE'),        --- A290, A390
	('MORAM',                       'ZHIDOU'),        --- ZD, D2S
	('E.WAGNER-UEBERLINGEN',        'COURB');         --- c-zen microcar


--- tests
DO $$
DECLARE n int;
BEGIN
	--- every make from the data (after make_fix) has to have a brand. if new data brings a make
	--- i didnt map yet, this stops the file, so no cars disappear without me noticing
	SELECT count(DISTINCT m.make) INTO n
	FROM (SELECT COALESCE(c.make, f.make) AS make
		  FROM cepik.v_passenger_cars c
		  LEFT JOIN dw.make_fix f ON f.cepik_model = c.model) m
	WHERE m.make IS NOT NULL
	  AND m.make NOT IN (SELECT cepik_make FROM dw.make_to_brand);
	IF n > 0 THEN RAISE EXCEPTION '% make(s) in the data have no row in dw.make_to_brand', n; END IF;

	--- every brand in dim_make should be used somewhere. if not, i probably made a typo
	SELECT count(*) INTO n
	FROM dw.dim_make d
	WHERE d.brand NOT IN (SELECT brand FROM dw.make_to_brand);
	IF n > 0 THEN RAISE EXCEPTION '% brand(s) in dw.dim_make are not used', n; END IF;

	SELECT count(*) INTO n FROM dw.dim_make;
	RAISE INFO 'Brands: %, make spellings mapped: %', n, (SELECT count(*) FROM dw.make_to_brand);
END $$;
