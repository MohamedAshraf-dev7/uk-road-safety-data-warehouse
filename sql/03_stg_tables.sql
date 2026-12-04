DROP TABLE IF EXISTS stg.collision;
CREATE TABLE stg.collision (
    collision_index                VARCHAR(13)    NOT NULL,
    collision_year                 SMALLINT       NOT NULL,
    latitude                       DECIMAL(9,6)   NULL,
    longitude                      DECIMAL(9,6)   NULL,
    police_force                   SMALLINT       NOT NULL,
    collision_severity             SMALLINT       NOT NULL,   -- 1 fatal, 2 serious, 3 slight
    number_of_vehicles             SMALLINT       NOT NULL,
    number_of_casualties           SMALLINT       NOT NULL,
    collision_date                 DATE           NOT NULL,
    day_of_week                    SMALLINT       NOT NULL,   -- 1 = Sunday
    collision_time                 TIME(0)        NULL,
    local_authority_ons_district   VARCHAR(9)     NULL,
    first_road_class               SMALLINT       NULL,
    first_road_number              INT            NULL,
    road_type                      SMALLINT       NULL,
    speed_limit                    SMALLINT       NULL,
    junction_detail                SMALLINT       NULL,
    junction_control               SMALLINT       NULL,
    second_road_class              SMALLINT       NULL,
    second_road_number             INT            NULL,
    pedestrian_crossing            SMALLINT       NULL,
    light_conditions               SMALLINT       NULL,
    weather_conditions             SMALLINT       NULL,
    road_surface_conditions        SMALLINT       NULL,
    carriageway_hazards            SMALLINT       NULL,
    urban_or_rural_area            SMALLINT       NULL,
    trunk_road_flag                SMALLINT       NULL,
    enhanced_collision_severity    SMALLINT       NULL,
    collision_injury_based         BIT            NOT NULL,
    collision_adjusted_serious     DECIMAL(9,5)   NOT NULL,
    collision_adjusted_slight      DECIMAL(9,5)   NOT NULL,
    CONSTRAINT PK_stg_collision PRIMARY KEY (collision_index)
);
GO

DROP TABLE IF EXISTS stg.vehicle;
CREATE TABLE stg.vehicle (
    collision_index                  VARCHAR(13)   NOT NULL,
    collision_year                   SMALLINT      NOT NULL,
    vehicle_reference                SMALLINT      NOT NULL,
    vehicle_type                     SMALLINT      NULL,
    vehicle_manoeuvre                SMALLINT      NULL,
    vehicle_direction_from           SMALLINT      NULL,
    vehicle_direction_to             SMALLINT      NULL,
    vehicle_location_restricted_lane SMALLINT      NULL,
    junction_location                SMALLINT      NULL,
    skidding_and_overturning         SMALLINT      NULL,
    hit_object_in_carriageway        SMALLINT      NULL,
    vehicle_leaving_carriageway      SMALLINT      NULL,
    hit_object_off_carriageway       SMALLINT      NULL,
    first_point_of_impact            SMALLINT      NULL,
    journey_purpose_of_driver        SMALLINT      NULL,
    sex_of_driver                    SMALLINT      NULL,
    age_of_driver                    SMALLINT      NULL,   -- NULL = unknown
    age_band_of_driver               SMALLINT      NULL,
    propulsion_code                  SMALLINT      NULL,
    age_of_vehicle                   SMALLINT      NULL,   -- NULL = unknown
    generic_make_model               NVARCHAR(100) NULL,   -- NULL = unknown
    driver_imd_decile                SMALLINT      NULL,   -- NULL = unknown
    escooter_flag                    BIT           NOT NULL,
    CONSTRAINT PK_stg_vehicle PRIMARY KEY (collision_index, vehicle_reference)
);
GO

DROP TABLE IF EXISTS stg.casualty;
CREATE TABLE stg.casualty (
    collision_index              VARCHAR(13)   NOT NULL,
    collision_year               SMALLINT      NOT NULL,
    vehicle_reference            SMALLINT      NOT NULL,
    casualty_reference           SMALLINT      NOT NULL,
    casualty_class               SMALLINT      NULL,
    sex_of_casualty              SMALLINT      NULL,
    age_of_casualty              SMALLINT      NULL,   -- NULL = unknown
    age_band_of_casualty         SMALLINT      NULL,
    casualty_severity            SMALLINT      NOT NULL,   -- 1 fatal, 2 serious, 3 slight
    pedestrian_location          SMALLINT      NULL,
    pedestrian_movement          SMALLINT      NULL,
    car_passenger                SMALLINT      NULL,
    casualty_type                SMALLINT      NULL,
    casualty_imd_decile          SMALLINT      NULL,   -- NULL = unknown
    enhanced_casualty_severity   SMALLINT      NULL,
    casualty_injury_based        BIT           NOT NULL,
    casualty_adjusted_serious    DECIMAL(9,5)  NOT NULL,
    casualty_adjusted_slight     DECIMAL(9,5)  NOT NULL,
    escooter_flag                BIT           NOT NULL,
    CONSTRAINT PK_stg_casualty PRIMARY KEY (collision_index, vehicle_reference, casualty_reference)
);
GO

