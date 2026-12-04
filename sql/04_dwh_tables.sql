DROP TABLE IF EXISTS dwh.fact_casualty;
DROP TABLE IF EXISTS dwh.fact_vehicle;
DROP TABLE IF EXISTS dwh.fact_collision;
DROP TABLE IF EXISTS dwh.dim_casualty;
DROP TABLE IF EXISTS dwh.dim_vehicle_impact;
DROP TABLE IF EXISTS dwh.dim_vehicle_movement;
DROP TABLE IF EXISTS dwh.dim_driver;
DROP TABLE IF EXISTS dwh.dim_vehicle;
DROP TABLE IF EXISTS dwh.dim_conditions;
DROP TABLE IF EXISTS dwh.dim_junction;
DROP TABLE IF EXISTS dwh.dim_road;
DROP TABLE IF EXISTS dwh.dim_location;
DROP TABLE IF EXISTS dwh.dim_deprivation;
DROP TABLE IF EXISTS dwh.dim_enhanced_severity;
DROP TABLE IF EXISTS dwh.dim_severity;
DROP TABLE IF EXISTS dwh.dim_time;
DROP TABLE IF EXISTS dwh.dim_date;
GO

/* ==========================================================
   1. DIMENSIONS
   ========================================================== */
CREATE TABLE dwh.dim_date (
    date_key              INT           NOT NULL PRIMARY KEY,   
    full_date             DATE          NOT NULL UNIQUE,
    [year]                SMALLINT      NOT NULL,
    quarter_number        TINYINT       NOT NULL,
    quarter_name          VARCHAR(10)   NOT NULL,               
    month_number          TINYINT       NOT NULL,
    month_name            VARCHAR(10)   NOT NULL,
    year_month            CHAR(7)       NOT NULL,               
    week_of_year          TINYINT       NOT NULL,
    day_of_month          TINYINT       NOT NULL,
    day_of_week_number    TINYINT       NOT NULL,               
    day_name              VARCHAR(10)   NOT NULL,
    is_weekend            BIT           NOT NULL
);
GO

CREATE TABLE dwh.dim_time (
    time_key      SMALLINT     NOT NULL PRIMARY KEY,           
    hour_24       SMALLINT     NULL,
    hour_label    VARCHAR(15)  NOT NULL,                      
    time_band     VARCHAR(30)  NOT NULL                         
);
GO


CREATE TABLE dwh.dim_severity (
    severity_key    SMALLINT      NOT NULL PRIMARY KEY,         
    severity_name   VARCHAR(20)   NOT NULL
);
GO


CREATE TABLE dwh.dim_enhanced_severity (
    enhanced_severity_key   SMALLINT      NOT NULL PRIMARY KEY, 
    enhanced_severity_name  VARCHAR(30)   NOT NULL
);
GO

CREATE TABLE dwh.dim_deprivation (
    deprivation_key    SMALLINT      NOT NULL PRIMARY KEY,      
    deprivation_name   VARCHAR(30)   NOT NULL
);
GO


CREATE TABLE dwh.dim_location (
    location_key               INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    police_force_code          SMALLINT      NOT NULL,
    police_force_name          NVARCHAR(150) NOT NULL,
    local_authority_ons_code   VARCHAR(9)    NOT NULL,          
    local_authority_name       NVARCHAR(150) NOT NULL,
    urban_or_rural_code        SMALLINT      NOT NULL,
    urban_or_rural_name        NVARCHAR(50)  NOT NULL,
    CONSTRAINT UQ_dim_location UNIQUE (police_force_code, local_authority_ons_code, urban_or_rural_code)
);
GO


CREATE TABLE dwh.dim_road (
    road_key                 INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    road_type_code           SMALLINT      NOT NULL,
    road_type_name           NVARCHAR(100) NOT NULL,
    first_road_class_code    SMALLINT      NOT NULL,
    first_road_class_name    NVARCHAR(100) NOT NULL,
    second_road_class_code   SMALLINT      NOT NULL,
    second_road_class_name   NVARCHAR(100) NOT NULL,
    speed_limit_code         SMALLINT      NOT NULL,            
    speed_limit_name         VARCHAR(20)   NOT NULL,            
    trunk_road_code          SMALLINT      NOT NULL,
    trunk_road_name          NVARCHAR(100) NOT NULL,
    CONSTRAINT UQ_dim_road UNIQUE (road_type_code, first_road_class_code, second_road_class_code,
                                   speed_limit_code, trunk_road_code)
);
GO


CREATE TABLE dwh.dim_junction (
    junction_key                INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    junction_detail_code        SMALLINT      NOT NULL,
    junction_detail_name        NVARCHAR(100) NOT NULL,
    junction_control_code       SMALLINT      NOT NULL,
    junction_control_name       NVARCHAR(100) NOT NULL,
    pedestrian_crossing_code    SMALLINT      NOT NULL,
    pedestrian_crossing_name    NVARCHAR(150) NOT NULL,
    CONSTRAINT UQ_dim_junction UNIQUE (junction_detail_code, junction_control_code, pedestrian_crossing_code)
);
GO


CREATE TABLE dwh.dim_conditions (
    conditions_key              INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    light_conditions_code       SMALLINT      NOT NULL,
    light_conditions_name       NVARCHAR(100) NOT NULL,
    weather_conditions_code     SMALLINT      NOT NULL,
    weather_conditions_name     NVARCHAR(100) NOT NULL,
    road_surface_code           SMALLINT      NOT NULL,
    road_surface_name           NVARCHAR(100) NOT NULL,
    carriageway_hazards_code    SMALLINT      NOT NULL,
    carriageway_hazards_name    NVARCHAR(150) NOT NULL,
    CONSTRAINT UQ_dim_conditions UNIQUE (light_conditions_code, weather_conditions_code,
                                         road_surface_code, carriageway_hazards_code)
);
GO


CREATE TABLE dwh.dim_vehicle (
    vehicle_key               INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    vehicle_type_code         SMALLINT      NOT NULL,
    vehicle_type_name         NVARCHAR(100) NOT NULL,
    propulsion_code           SMALLINT      NOT NULL,
    propulsion_name           NVARCHAR(100) NOT NULL,
    journey_purpose_code      SMALLINT      NOT NULL,
    journey_purpose_name      NVARCHAR(100) NOT NULL,
    is_escooter               BIT           NOT NULL,
    CONSTRAINT UQ_dim_vehicle UNIQUE (vehicle_type_code, propulsion_code, journey_purpose_code, is_escooter)
);
GO


CREATE TABLE dwh.dim_driver (
    driver_key             INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    sex_of_driver_code     SMALLINT      NOT NULL,
    sex_of_driver_name     NVARCHAR(50)  NOT NULL,
    age_band_code          SMALLINT      NOT NULL,
    age_band_name          NVARCHAR(30)  NOT NULL,
    CONSTRAINT UQ_dim_driver UNIQUE (sex_of_driver_code, age_band_code)
);
GO


CREATE TABLE dwh.dim_vehicle_movement (
    movement_key               INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    manoeuvre_code             SMALLINT      NOT NULL,
    manoeuvre_name             NVARCHAR(100) NOT NULL,
    direction_from_code        SMALLINT      NOT NULL,
    direction_from_name        NVARCHAR(50)  NOT NULL,
    direction_to_code          SMALLINT      NOT NULL,
    direction_to_name          NVARCHAR(50)  NOT NULL,
    restricted_lane_code       SMALLINT      NOT NULL,
    restricted_lane_name       NVARCHAR(100) NOT NULL,
    junction_location_code     SMALLINT      NOT NULL,
    junction_location_name     NVARCHAR(150) NOT NULL,
    CONSTRAINT UQ_dim_vehicle_movement UNIQUE (manoeuvre_code, direction_from_code, direction_to_code,
                                               restricted_lane_code, junction_location_code)
);
GO


CREATE TABLE dwh.dim_vehicle_impact (
    impact_key                    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    first_point_of_impact_code    SMALLINT      NOT NULL,
    first_point_of_impact_name    NVARCHAR(50)  NOT NULL,
    skidding_overturning_code     SMALLINT      NOT NULL,
    skidding_overturning_name     NVARCHAR(100) NOT NULL,
    hit_object_in_carriageway_code SMALLINT     NOT NULL,
    hit_object_in_carriageway_name NVARCHAR(100) NOT NULL,
    leaving_carriageway_code      SMALLINT      NOT NULL,
    leaving_carriageway_name      NVARCHAR(100) NOT NULL,
    hit_object_off_carriageway_code SMALLINT    NOT NULL,
    hit_object_off_carriageway_name NVARCHAR(100) NOT NULL,
    CONSTRAINT UQ_dim_vehicle_impact UNIQUE (first_point_of_impact_code, skidding_overturning_code,
        hit_object_in_carriageway_code, leaving_carriageway_code, hit_object_off_carriageway_code)
);
GO


CREATE TABLE dwh.dim_casualty (
    casualty_key               INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    casualty_class_code        SMALLINT      NOT NULL,
    casualty_class_name        NVARCHAR(50)  NOT NULL,
    sex_of_casualty_code       SMALLINT      NOT NULL,
    sex_of_casualty_name       NVARCHAR(50)  NOT NULL,
    age_band_code              SMALLINT      NOT NULL,
    age_band_name              NVARCHAR(30)  NOT NULL,
    casualty_type_code         SMALLINT      NOT NULL,
    casualty_type_name         NVARCHAR(100) NOT NULL,
    pedestrian_location_code   SMALLINT      NOT NULL,
    pedestrian_location_name   NVARCHAR(150) NOT NULL,
    pedestrian_movement_code   SMALLINT      NOT NULL,
    pedestrian_movement_name   NVARCHAR(150) NOT NULL,
    car_passenger_code         SMALLINT      NOT NULL,
    car_passenger_name         NVARCHAR(100) NOT NULL,
    is_escooter                BIT           NOT NULL,
    CONSTRAINT UQ_dim_casualty UNIQUE (casualty_class_code, sex_of_casualty_code, age_band_code,
        casualty_type_code, pedestrian_location_code, pedestrian_movement_code, car_passenger_code, is_escooter)
);
GO



/* ==========================================================
   3. FACT TABLES
   ========================================================== */

/* ---- fact_collision : grain = one collision ---- */
CREATE TABLE dwh.fact_collision (
    collision_index              VARCHAR(13)   NOT NULL PRIMARY KEY,   -- degenerate key
    date_key                     INT           NOT NULL,
    time_key                     SMALLINT      NOT NULL,
    location_key                 INT           NOT NULL,
    road_key                     INT           NOT NULL,
    junction_key                 INT           NOT NULL,
    conditions_key               INT           NOT NULL,
    severity_key                 SMALLINT      NOT NULL,
    enhanced_severity_key        SMALLINT      NOT NULL,
    first_road_number            INT           NULL,
    second_road_number           INT           NULL,
    latitude                     DECIMAL(9,6)  NULL,
    longitude                    DECIMAL(9,6)  NULL,
    collision_count              SMALLINT      NOT NULL DEFAULT 1,
    number_of_vehicles           SMALLINT      NOT NULL,
    number_of_casualties         SMALLINT      NOT NULL,
    collision_adjusted_serious   DECIMAL(9,5)  NOT NULL,
    collision_adjusted_slight    DECIMAL(9,5)  NOT NULL,
    is_injury_based              BIT           NOT NULL,
    CONSTRAINT FK_fc_date       FOREIGN KEY (date_key)              REFERENCES dwh.dim_date (date_key),
    CONSTRAINT FK_fc_time       FOREIGN KEY (time_key)              REFERENCES dwh.dim_time (time_key),
    CONSTRAINT FK_fc_location   FOREIGN KEY (location_key)          REFERENCES dwh.dim_location (location_key),
    CONSTRAINT FK_fc_road       FOREIGN KEY (road_key)              REFERENCES dwh.dim_road (road_key),
    CONSTRAINT FK_fc_junction   FOREIGN KEY (junction_key)          REFERENCES dwh.dim_junction (junction_key),
    CONSTRAINT FK_fc_conditions FOREIGN KEY (conditions_key)        REFERENCES dwh.dim_conditions (conditions_key),
    CONSTRAINT FK_fc_severity   FOREIGN KEY (severity_key)          REFERENCES dwh.dim_severity (severity_key),
    CONSTRAINT FK_fc_enhanced   FOREIGN KEY (enhanced_severity_key) REFERENCES dwh.dim_enhanced_severity (enhanced_severity_key)
);
GO

/* ---- fact_vehicle : grain = one vehicle in one collision ---- */
CREATE TABLE dwh.fact_vehicle (
    collision_index              VARCHAR(13)   NOT NULL,
    vehicle_reference            SMALLINT      NOT NULL,
    date_key                     INT           NOT NULL,
    location_key                 INT           NOT NULL,
    collision_severity_key       SMALLINT      NOT NULL,   -- severity of the whole collision
    vehicle_key                  INT           NOT NULL,
    driver_key                   INT           NOT NULL,
    movement_key                 INT           NOT NULL,
    impact_key                   INT           NOT NULL,
    driver_deprivation_key       SMALLINT      NOT NULL,
    vehicle_count                SMALLINT      NOT NULL DEFAULT 1,
    age_of_driver                SMALLINT      NULL,
    age_of_vehicle               SMALLINT      NULL,
    CONSTRAINT PK_fact_vehicle PRIMARY KEY (collision_index, vehicle_reference),
    CONSTRAINT FK_fv_collision  FOREIGN KEY (collision_index)        REFERENCES dwh.fact_collision (collision_index),
    CONSTRAINT FK_fv_date       FOREIGN KEY (date_key)               REFERENCES dwh.dim_date (date_key),
    CONSTRAINT FK_fv_location   FOREIGN KEY (location_key)           REFERENCES dwh.dim_location (location_key),
    CONSTRAINT FK_fv_severity   FOREIGN KEY (collision_severity_key) REFERENCES dwh.dim_severity (severity_key),
    CONSTRAINT FK_fv_vehicle    FOREIGN KEY (vehicle_key)            REFERENCES dwh.dim_vehicle (vehicle_key),
    CONSTRAINT FK_fv_driver     FOREIGN KEY (driver_key)             REFERENCES dwh.dim_driver (driver_key),
    CONSTRAINT FK_fv_movement   FOREIGN KEY (movement_key)           REFERENCES dwh.dim_vehicle_movement (movement_key),
    CONSTRAINT FK_fv_impact     FOREIGN KEY (impact_key)             REFERENCES dwh.dim_vehicle_impact (impact_key),
    CONSTRAINT FK_fv_deprivation FOREIGN KEY (driver_deprivation_key) REFERENCES dwh.dim_deprivation (deprivation_key)
);
GO

/* ---- fact_casualty : grain = one casualty ---- */
CREATE TABLE dwh.fact_casualty (
    collision_index              VARCHAR(13)   NOT NULL,
    vehicle_reference            SMALLINT      NOT NULL,   -- links the casualty to its vehicle
    casualty_reference           SMALLINT      NOT NULL,
    date_key                     INT           NOT NULL,
    location_key                 INT           NOT NULL,
    casualty_key                 INT           NOT NULL,
    casualty_severity_key        SMALLINT      NOT NULL,
    enhanced_severity_key        SMALLINT      NOT NULL,
    deprivation_key              SMALLINT      NOT NULL,
    casualty_count               SMALLINT      NOT NULL DEFAULT 1,
    age_of_casualty              SMALLINT      NULL,
    casualty_adjusted_serious    DECIMAL(9,5)  NOT NULL,
    casualty_adjusted_slight     DECIMAL(9,5)  NOT NULL,
    is_injury_based              BIT           NOT NULL,
    CONSTRAINT PK_fact_casualty PRIMARY KEY (collision_index, vehicle_reference, casualty_reference),
    CONSTRAINT FK_fk_collision  FOREIGN KEY (collision_index)        REFERENCES dwh.fact_collision (collision_index),
    CONSTRAINT FK_fk_date       FOREIGN KEY (date_key)               REFERENCES dwh.dim_date (date_key),
    CONSTRAINT FK_fk_location   FOREIGN KEY (location_key)           REFERENCES dwh.dim_location (location_key),
    CONSTRAINT FK_fk_casualty   FOREIGN KEY (casualty_key)           REFERENCES dwh.dim_casualty (casualty_key),
    CONSTRAINT FK_fk_severity   FOREIGN KEY (casualty_severity_key)  REFERENCES dwh.dim_severity (severity_key),
    CONSTRAINT FK_fk_enhanced   FOREIGN KEY (enhanced_severity_key)  REFERENCES dwh.dim_enhanced_severity (enhanced_severity_key),
    CONSTRAINT FK_fk_deprivation FOREIGN KEY (deprivation_key)       REFERENCES dwh.dim_deprivation (deprivation_key)
);
GO

DELETE FROM dwh.fact_casualty;
DELETE FROM dwh.fact_vehicle;
DELETE FROM dwh.fact_collision;
GO

INSERT INTO dwh.dim_severity (severity_key, severity_name)
SELECT v.k, v.n FROM (VALUES (-1,'Unknown'),(1,'Fatal'),(2,'Serious'),(3,'Slight')) v(k, n)
WHERE NOT EXISTS (SELECT 1 FROM dwh.dim_severity d WHERE d.severity_key = v.k);

INSERT INTO dwh.dim_enhanced_severity (enhanced_severity_key, enhanced_severity_name)
SELECT v.k, v.n FROM (VALUES (-1,'Unknown'),(1,'Fatal'),(3,'Slight'),(5,'Very Serious'),(6,'Moderately Serious'),(7,'Less Serious')) v(k, n)
WHERE NOT EXISTS (SELECT 1 FROM dwh.dim_enhanced_severity d WHERE d.enhanced_severity_key = v.k);

INSERT INTO dwh.dim_deprivation (deprivation_key, deprivation_name)
SELECT v.k, v.n FROM (VALUES (-1,'Unknown'),
  (1,'Most deprived 10%'),(2,'More deprived 10-20%'),(3,'More deprived 20-30%'),(4,'More deprived 30-40%'),
  (5,'More deprived 40-50%'),(6,'Less deprived 40-50%'),(7,'Less deprived 30-40%'),(8,'Less deprived 20-30%'),
  (9,'Less deprived 10-20%'),(10,'Least deprived 10%')) v(k, n)
WHERE NOT EXISTS (SELECT 1 FROM dwh.dim_deprivation d WHERE d.deprivation_key = v.k);

INSERT INTO dwh.dim_time (time_key, hour_24, hour_label, time_band)
SELECT -1, NULL, 'Unknown', 'Unknown'
WHERE NOT EXISTS (SELECT 1 FROM dwh.dim_time d WHERE d.time_key = -1);
GO



IF NOT EXISTS (SELECT 1 FROM dwh.dim_location WHERE location_key = -1)
BEGIN
    DELETE FROM dwh.dim_location WHERE police_force_code = -1 AND local_authority_ons_code = '-1' AND urban_or_rural_code = -1;
    SET IDENTITY_INSERT dwh.dim_location ON;
    INSERT INTO dwh.dim_location (location_key, police_force_code, police_force_name, local_authority_ons_code, local_authority_name, urban_or_rural_code, urban_or_rural_name)
    VALUES (-1, -1, 'Unknown', '-1', 'Unknown', -1, 'Unknown');
    SET IDENTITY_INSERT dwh.dim_location OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_road WHERE road_key = -1)
BEGIN
    DELETE FROM dwh.dim_road WHERE road_type_code = -1 AND first_road_class_code = -1 AND second_road_class_code = -1 AND speed_limit_code = -1 AND trunk_road_code = -1;
    SET IDENTITY_INSERT dwh.dim_road ON;
    INSERT INTO dwh.dim_road (road_key, road_type_code, road_type_name, first_road_class_code, first_road_class_name, second_road_class_code, second_road_class_name, speed_limit_code, speed_limit_name, trunk_road_code, trunk_road_name)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown');
    SET IDENTITY_INSERT dwh.dim_road OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_junction WHERE junction_key = -1)
BEGIN
    DELETE FROM dwh.dim_junction WHERE junction_detail_code = -1 AND junction_control_code = -1 AND pedestrian_crossing_code = -1;
    SET IDENTITY_INSERT dwh.dim_junction ON;
    INSERT INTO dwh.dim_junction (junction_key, junction_detail_code, junction_detail_name, junction_control_code, junction_control_name, pedestrian_crossing_code, pedestrian_crossing_name)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown', -1, 'Unknown');
    SET IDENTITY_INSERT dwh.dim_junction OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_conditions WHERE conditions_key = -1)
BEGIN
    DELETE FROM dwh.dim_conditions WHERE light_conditions_code = -1 AND weather_conditions_code = -1 AND road_surface_code = -1 AND carriageway_hazards_code = -1;
    SET IDENTITY_INSERT dwh.dim_conditions ON;
    INSERT INTO dwh.dim_conditions (conditions_key, light_conditions_code, light_conditions_name, weather_conditions_code, weather_conditions_name, road_surface_code, road_surface_name, carriageway_hazards_code, carriageway_hazards_name)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown');
    SET IDENTITY_INSERT dwh.dim_conditions OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_vehicle WHERE vehicle_key = -1)
BEGIN
    DELETE FROM dwh.dim_vehicle WHERE vehicle_type_code = -1 AND propulsion_code = -1 AND journey_purpose_code = -1 AND is_escooter = 0;
    SET IDENTITY_INSERT dwh.dim_vehicle ON;
    INSERT INTO dwh.dim_vehicle (vehicle_key, vehicle_type_code, vehicle_type_name, propulsion_code, propulsion_name, journey_purpose_code, journey_purpose_name, is_escooter)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', 0);
    SET IDENTITY_INSERT dwh.dim_vehicle OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_driver WHERE driver_key = -1)
BEGIN
    DELETE FROM dwh.dim_driver WHERE sex_of_driver_code = -1 AND age_band_code = -1;
    SET IDENTITY_INSERT dwh.dim_driver ON;
    INSERT INTO dwh.dim_driver (driver_key, sex_of_driver_code, sex_of_driver_name, age_band_code, age_band_name)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown');
    SET IDENTITY_INSERT dwh.dim_driver OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_vehicle_movement WHERE movement_key = -1)
BEGIN
    DELETE FROM dwh.dim_vehicle_movement WHERE manoeuvre_code = -1 AND direction_from_code = -1 AND direction_to_code = -1 AND restricted_lane_code = -1 AND junction_location_code = -1;
    SET IDENTITY_INSERT dwh.dim_vehicle_movement ON;
    INSERT INTO dwh.dim_vehicle_movement (movement_key, manoeuvre_code, manoeuvre_name, direction_from_code, direction_from_name, direction_to_code, direction_to_name, restricted_lane_code, restricted_lane_name, junction_location_code, junction_location_name)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown');
    SET IDENTITY_INSERT dwh.dim_vehicle_movement OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_vehicle_impact WHERE impact_key = -1)
BEGIN
    DELETE FROM dwh.dim_vehicle_impact WHERE first_point_of_impact_code = -1 AND skidding_overturning_code = -1 AND hit_object_in_carriageway_code = -1 AND leaving_carriageway_code = -1 AND hit_object_off_carriageway_code = -1;
    SET IDENTITY_INSERT dwh.dim_vehicle_impact ON;
    INSERT INTO dwh.dim_vehicle_impact (impact_key, first_point_of_impact_code, first_point_of_impact_name, skidding_overturning_code, skidding_overturning_name, hit_object_in_carriageway_code, hit_object_in_carriageway_name, leaving_carriageway_code, leaving_carriageway_name, hit_object_off_carriageway_code, hit_object_off_carriageway_name)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown');
    SET IDENTITY_INSERT dwh.dim_vehicle_impact OFF;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dwh.dim_casualty WHERE casualty_key = -1)
BEGIN
    DELETE FROM dwh.dim_casualty WHERE casualty_class_code = -1 AND sex_of_casualty_code = -1 AND age_band_code = -1 AND casualty_type_code = -1 AND pedestrian_location_code = -1 AND pedestrian_movement_code = -1 AND car_passenger_code = -1 AND is_escooter = 0;
    SET IDENTITY_INSERT dwh.dim_casualty ON;
    INSERT INTO dwh.dim_casualty (casualty_key, casualty_class_code, casualty_class_name, sex_of_casualty_code, sex_of_casualty_name, age_band_code, age_band_name, casualty_type_code, casualty_type_name, pedestrian_location_code, pedestrian_location_name, pedestrian_movement_code, pedestrian_movement_name, car_passenger_code, car_passenger_name, is_escooter)
    VALUES (-1, -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', -1, 'Unknown', 0);
    SET IDENTITY_INSERT dwh.dim_casualty OFF;
END;
GO

/* ==========================================================
   STEP 9 - Lookup reject table (audit of new / unknown dimension values)
   The fact loads still load every row (a failed lookup becomes the Unknown key -1),
   and SSIS also writes one row here for each fact row that had a failed lookup,
   so that new dimension values are visible and can be added on purpose.
   Structure only; the rows are written by SSIS.
   ========================================================== */
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'etl') EXEC('CREATE SCHEMA etl');
GO

DROP VIEW  IF EXISTS etl.vw_lookup_reject_summary;
DROP TABLE IF EXISTS etl.lookup_reject;
GO

CREATE TABLE etl.lookup_error (
    reject_id       BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    load_date       DATETIME2(0)    NOT NULL DEFAULT SYSDATETIME(),
    fact_table      NVARCHAR(30)    NOT NULL,   -- fact_collision | fact_vehicle | fact_casualty
    row_key         NVARCHAR(60)    NOT NULL,   -- collision_index [/vehicle_reference [/casualty_reference]]
    failed_lookups  NVARCHAR(200)   NOT NULL,   -- e.g. 'road;junction;'
    failed_values   NVARCHAR(1000)  NOT NULL,   -- the source codes that were not found
    action_taken    NVARCHAR(60)    NOT NULL DEFAULT 'Rejected - not loaded'
);
GO

-- Review: one line per distinct problem, with the number of fact rows affected
CREATE VIEW etl.vw_lookup_error AS
SELECT fact_table, failed_lookups, failed_values,
       COUNT(*)       AS fact_rows,
       MIN(load_date) AS first_seen
FROM etl.lookup_error
GROUP BY fact_table, failed_lookups, failed_values;
GO

/* ----------------------------------------------------------
   Use (not run here)
   1. Clear the table at the start of each fact run (add to the "Truncate Fact Tables" task):
          TRUNCATE TABLE etl.lookup_reject;
   2. After a run, review:
          SELECT * FROM etl.vw_lookup_reject_summary ORDER BY fact_rows DESC;
      Expected after a clean full load: no rows.
   3. If values are listed, run the dimension package (new combinations are added by the
      "Already in dim_..." lookup), then run the facts again: the rows get their real keys.
   ---------------------------------------------------------- */