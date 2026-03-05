CREATE OR REPLACE VIEW VW_FACT_FOOD_NUTRIENTS_100G AS
SELECT
    fd.ndb_no,
    fd.shrt_desc                  AS food_item,
    fg.fdgrp_desc                 AS category,

    /* Basis for all nutrient values from NUT_DATA:
       Nutr_Val is reported per 100g edible portion (SR-Legacy standard). */
    'per 100g edible portion'     AS basis,

    /* --- Energy and Macros --- */
    MAX(CASE WHEN nd.nutr_no = '208' THEN nd.nutr_val END) AS kcal,          -- 208 = Energy (kcal)
    MAX(CASE WHEN nd.nutr_no = '203' THEN nd.nutr_val END) AS protein_g,     -- 203 = Protein (g)
    MAX(CASE WHEN nd.nutr_no = '204' THEN nd.nutr_val END) AS total_fat_g,   -- 204 = Total lipid (fat) (g)
    MAX(CASE WHEN nd.nutr_no = '205' THEN nd.nutr_val END) AS carbs_g,       -- 205 = Carbohydrate, by difference (g)
    MAX(CASE WHEN nd.nutr_no = '291' THEN nd.nutr_val END) AS fiber_g,       -- 291 = Fiber, total dietary (g)
    MAX(CASE WHEN nd.nutr_no = '269' THEN nd.nutr_val END) AS sugars_g,      -- 269 = Sugars, total (g)

    /* --- Minerals --- */
    MAX(CASE WHEN nd.nutr_no = '301' THEN nd.nutr_val END) AS calcium_mg,    -- 301 = Calcium (mg)
    MAX(CASE WHEN nd.nutr_no = '303' THEN nd.nutr_val END) AS iron_mg,       -- 303 = Iron (mg)
    MAX(CASE WHEN nd.nutr_no = '304' THEN nd.nutr_val END) AS magnesium_mg,  -- 304 = Magnesium (mg)
    MAX(CASE WHEN nd.nutr_no = '305' THEN nd.nutr_val END) AS phosphorus_mg, -- 305 = Phosphorus (mg)
    MAX(CASE WHEN nd.nutr_no = '306' THEN nd.nutr_val END) AS potassium_mg,  -- 306 = Potassium (mg)
    MAX(CASE WHEN nd.nutr_no = '307' THEN nd.nutr_val END) AS sodium_mg,     -- 307 = Sodium (mg)
    MAX(CASE WHEN nd.nutr_no = '309' THEN nd.nutr_val END) AS zinc_mg,       -- 309 = Zinc (mg)

    /* --- Vitamins (note units differ by vitamin) --- */
    MAX(CASE WHEN nd.nutr_no = '318' THEN nd.nutr_val END) AS vit_a_iu,      -- 318 = Vitamin A, IU (IU)
    MAX(CASE WHEN nd.nutr_no = '320' THEN nd.nutr_val END) AS vit_a_rae_ug,  -- 320 = Vitamin A, RAE (µg)
    MAX(CASE WHEN nd.nutr_no = '401' THEN nd.nutr_val END) AS vit_c_mg,      -- 401 = Vitamin C, total ascorbic acid (mg)
    MAX(CASE WHEN nd.nutr_no = '415' THEN nd.nutr_val END) AS vit_b6_mg,     -- 415 = Vitamin B-6 (mg)
    MAX(CASE WHEN nd.nutr_no = '418' THEN nd.nutr_val END) AS vit_b12_ug,    -- 418 = Vitamin B-12 (µg)
    MAX(CASE WHEN nd.nutr_no = '323' THEN nd.nutr_val END) AS vit_e_mg,      -- 323 = Vitamin E (alpha-tocopherol) (mg)
    MAX(CASE WHEN nd.nutr_no = '328' THEN nd.nutr_val END) AS vit_d_ug       -- 328 = Vitamin D (D2 + D3) (µg)

FROM food_des fd
JOIN fd_group fg
  ON fg.fdgrp_cd = fd.fdgrp_cd
LEFT JOIN nut_data nd
  ON nd.ndb_no = fd.ndb_no
 AND nd.nutr_no IN (
    /* Energy and macros */
    '208','203','204','205','291','269',
    /* Minerals */
    '301','303','304','305','306','307','309',
    /* Vitamins */
    '318','320','401','415','418','323','328'
 )


GROUP BY
    fd.ndb_no, fd.shrt_desc, fg.fdgrp_desc
ORDER BY
    fg.fdgrp_desc, fd.shrt_desc
;

CREATE USER app_schema IDENTIFIED BY "StrongPassword123!";
GRANT CREATE SESSION TO app_schema;
GRANT CREATE TABLE TO app_schema;
GRANT CREATE VIEW TO app_schema;
GRANT CREATE SEQUENCE TO app_schema;
CREATE SYNONYM app_schema.VW_FACT_FOOD_NUTRIENTS_100G FOR admin.VW_FACT_FOOD_NUTRIENTS_100G;
GRANT SELECT ON app_schema.VW_FACT_FOOD_NUTRIENTS_100G TO dennis;




CREATE USER app_schema IDENTIFIED BY "StrongPassword123!";
GRANT CREATE SESSION TO app_schema;
GRANT CREATE TABLE TO app_schema;
GRANT CREATE VIEW TO app_schema;
GRANT CREATE SEQUENCE TO app_schema;
ALTER USER app_schema QUOTA UNLIMITED ON DATA;
CREATE SYNONYM app_schema.VW_FACT_FOOD_NUTRIENTS_100G FOR admin.VW_FACT_FOOD_NUTRIENTS_100G;
GRANT SELECT ON app_schema.VW_FACT_FOOD_NUTRIENTS_100G TO dennis;
GRANT SELECT ON ADMIN.VW_FACT_FOOD_NUTRIENTS_100G TO APP_SCHEMA;