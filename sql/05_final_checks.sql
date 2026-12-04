/* ==========================================================
   STEP 7 - Final checks after a full ETL run
   Every row should say OK. Expected values were computed from the source CSV files.
   Run order of the ETL: stg -> dimensions -> fact_collision -> fact_vehicle -> fact_casualty
   ========================================================== */
SELECT check_name, actual, expected,
       CASE WHEN actual = expected THEN 'OK' ELSE 'CHECK' END AS result
FROM (
SELECT 'stg.collision rows' AS check_name, CAST((SELECT COUNT(*) FROM stg.collision) AS BIGINT) AS actual, CAST(513801 AS BIGINT) AS expected
UNION ALL SELECT 'stg.vehicle rows' AS check_name, CAST((SELECT COUNT(*) FROM stg.vehicle) AS BIGINT) AS actual, CAST(937265 AS BIGINT) AS expected
UNION ALL SELECT 'stg.casualty rows' AS check_name, CAST((SELECT COUNT(*) FROM stg.casualty) AS BIGINT) AS actual, CAST(652821 AS BIGINT) AS expected
UNION ALL SELECT 'dim_date rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_date) AS BIGINT) AS actual, CAST(1826 AS BIGINT) AS expected
UNION ALL SELECT 'dim_time rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_time) AS BIGINT) AS actual, CAST(25 AS BIGINT) AS expected
UNION ALL SELECT 'dim_severity rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_severity) AS BIGINT) AS actual, CAST(4 AS BIGINT) AS expected
UNION ALL SELECT 'dim_enhanced_severity rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_enhanced_severity) AS BIGINT) AS actual, CAST(6 AS BIGINT) AS expected
UNION ALL SELECT 'dim_deprivation rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_deprivation) AS BIGINT) AS actual, CAST(11 AS BIGINT) AS expected
UNION ALL SELECT 'dim_location rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_location) AS BIGINT) AS actual, CAST(788 AS BIGINT) AS expected
UNION ALL SELECT 'dim_road rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_road) AS BIGINT) AS actual, CAST(1691 AS BIGINT) AS expected
UNION ALL SELECT 'dim_junction rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_junction) AS BIGINT) AS actual, CAST(407 AS BIGINT) AS expected
UNION ALL SELECT 'dim_conditions rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_conditions) AS BIGINT) AS actual, CAST(1261 AS BIGINT) AS expected
UNION ALL SELECT 'dim_vehicle rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_vehicle) AS BIGINT) AS actual, CAST(436 AS BIGINT) AS expected
UNION ALL SELECT 'dim_driver rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_driver) AS BIGINT) AS actual, CAST(47 AS BIGINT) AS expected
UNION ALL SELECT 'dim_vehicle_movement rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_vehicle_movement) AS BIGINT) AS actual, CAST(14923 AS BIGINT) AS expected
UNION ALL SELECT 'dim_vehicle_impact rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_vehicle_impact) AS BIGINT) AS actual, CAST(5194 AS BIGINT) AS expected
UNION ALL SELECT 'dim_casualty rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.dim_casualty) AS BIGINT) AS actual, CAST(3418 AS BIGINT) AS expected
UNION ALL SELECT 'fact_collision rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision) AS BIGINT) AS actual, CAST(513801 AS BIGINT) AS expected
UNION ALL SELECT 'fact_vehicle rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle) AS BIGINT) AS actual, CAST(937265 AS BIGINT) AS expected
UNION ALL SELECT 'fact_casualty rows' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty) AS BIGINT) AS actual, CAST(652821 AS BIGINT) AS expected
UNION ALL SELECT 'collision header: sum of vehicles' AS check_name, CAST((SELECT SUM(number_of_vehicles) FROM dwh.fact_collision) AS BIGINT) AS actual, CAST(937265 AS BIGINT) AS expected
UNION ALL SELECT 'collision header: sum of casualties' AS check_name, CAST((SELECT SUM(number_of_casualties) FROM dwh.fact_collision) AS BIGINT) AS actual, CAST(652821 AS BIGINT) AS expected
UNION ALL SELECT 'collisions: fatal' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE severity_key = 1) AS BIGINT) AS actual, CAST(7553 AS BIGINT) AS expected
UNION ALL SELECT 'collisions: serious' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE severity_key = 2) AS BIGINT) AS actual, CAST(116813 AS BIGINT) AS expected
UNION ALL SELECT 'collisions: slight' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE severity_key = 3) AS BIGINT) AS actual, CAST(389435 AS BIGINT) AS expected
UNION ALL SELECT 'collisions: injury-based' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE is_injury_based = 1) AS BIGINT) AS actual, CAST(309049 AS BIGINT) AS expected
UNION ALL SELECT 'collisions: no coordinates' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE latitude IS NULL) AS BIGINT) AS actual, CAST(53 AS BIGINT) AS expected
UNION ALL SELECT 'collisions: adjusted serious (rounded)' AS check_name, CAST((SELECT CAST(ROUND(SUM(collision_adjusted_serious),0) AS BIGINT) FROM dwh.fact_collision) AS BIGINT) AS actual, CAST(122365 AS BIGINT) AS expected
UNION ALL SELECT 'collisions: adjusted slight (rounded)' AS check_name, CAST((SELECT CAST(ROUND(SUM(collision_adjusted_slight),0) AS BIGINT) FROM dwh.fact_collision) AS BIGINT) AS actual, CAST(383883 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: fatal' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty WHERE casualty_severity_key = 1) AS BIGINT) AS actual, CAST(8033 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: serious' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty WHERE casualty_severity_key = 2) AS BIGINT) AS actual, CAST(129011 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: slight' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty WHERE casualty_severity_key = 3) AS BIGINT) AS actual, CAST(515777 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: injury-based' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty WHERE is_injury_based = 1) AS BIGINT) AS actual, CAST(426285 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: adjusted serious (rounded)' AS check_name, CAST((SELECT CAST(ROUND(SUM(casualty_adjusted_serious),0) AS BIGINT) FROM dwh.fact_casualty) AS BIGINT) AS actual, CAST(135057 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: adjusted slight (rounded)' AS check_name, CAST((SELECT CAST(ROUND(SUM(casualty_adjusted_slight),0) AS BIGINT) FROM dwh.fact_casualty) AS BIGINT) AS actual, CAST(509731 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: age unknown (NULL)' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty WHERE age_of_casualty IS NULL) AS BIGINT) AS actual, CAST(14106 AS BIGINT) AS expected
UNION ALL SELECT 'casualties: deprivation unknown' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty WHERE deprivation_key = -1) AS BIGINT) AS actual, CAST(73236 AS BIGINT) AS expected
UNION ALL SELECT 'vehicles: driver age unknown (NULL)' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE age_of_driver IS NULL) AS BIGINT) AS actual, CAST(142240 AS BIGINT) AS expected
UNION ALL SELECT 'vehicles: vehicle age unknown (NULL)' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE age_of_vehicle IS NULL) AS BIGINT) AS actual, CAST(363287 AS BIGINT) AS expected
UNION ALL SELECT 'vehicles: deprivation unknown' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE driver_deprivation_key = -1) AS BIGINT) AS actual, CAST(199518 AS BIGINT) AS expected
UNION ALL SELECT 'vehicles by collision severity: fatal' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE collision_severity_key = 1) AS BIGINT) AS actual, CAST(13390 AS BIGINT) AS expected
UNION ALL SELECT 'vehicles by collision severity: serious' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE collision_severity_key = 2) AS BIGINT) AS actual, CAST(203410 AS BIGINT) AS expected
UNION ALL SELECT 'vehicles by collision severity: slight' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE collision_severity_key = 3) AS BIGINT) AS actual, CAST(720465 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: collision -> location' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE location_key = -1) AS BIGINT) AS actual, CAST(0 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: collision -> road' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE road_key = -1) AS BIGINT) AS actual, CAST(0 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: collision -> junction' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE junction_key = -1) AS BIGINT) AS actual, CAST(145 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: collision -> conditions' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_collision WHERE conditions_key = -1) AS BIGINT) AS actual, CAST(0 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: vehicle -> vehicle' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE vehicle_key = -1) AS BIGINT) AS actual, CAST(4 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: vehicle -> driver' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE driver_key = -1) AS BIGINT) AS actual, CAST(7278 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: vehicle -> movement' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE movement_key = -1) AS BIGINT) AS actual, CAST(4285 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: vehicle -> impact' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_vehicle WHERE impact_key = -1) AS BIGINT) AS actual, CAST(2150 AS BIGINT) AS expected
UNION ALL SELECT 'Unknown keys: casualty -> casualty' AS check_name, CAST((SELECT COUNT(*) FROM dwh.fact_casualty WHERE casualty_key = -1) AS BIGINT) AS actual, CAST(0 AS BIGINT) AS expected
) c
ORDER BY CASE WHEN actual = expected THEN 1 ELSE 0 END, check_name;

