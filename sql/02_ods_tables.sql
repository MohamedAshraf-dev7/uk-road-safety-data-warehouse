create database UkRoadsDB;
go
use UkRoadsDB;
go
create schema ods;
go
create schema stg;
go 


CREATE TABLE ods.road_collision (
    collision_index                                   NVARCHAR(100),
    collision_year                                    NVARCHAR(100),
    collision_ref_no                                  NVARCHAR(100),
    location_easting_osgr                             NVARCHAR(100),
    location_northing_osgr                            NVARCHAR(100),
    longitude                                         NVARCHAR(100),
    latitude                                          NVARCHAR(100),
    police_force                                      NVARCHAR(100),
    collision_severity                                NVARCHAR(100),
    number_of_vehicles                                NVARCHAR(100),
    number_of_casualties                              NVARCHAR(100),
    [date]                                            NVARCHAR(100),
    day_of_week                                       NVARCHAR(100),
    [time]                                            NVARCHAR(100),
    local_authority_district                          NVARCHAR(100),
    local_authority_ons_district                      NVARCHAR(100),
    local_authority_highway                           NVARCHAR(100),
    local_authority_highway_current                   NVARCHAR(100),
    first_road_class                                  NVARCHAR(100),
    first_road_number                                 NVARCHAR(100),
    road_type                                         NVARCHAR(100),
    speed_limit                                       NVARCHAR(100),
    junction_detail_historic                          NVARCHAR(100),
    junction_detail                                   NVARCHAR(100),
    junction_control                                  NVARCHAR(100),
    second_road_class                                 NVARCHAR(100),
    second_road_number                                NVARCHAR(100),
    pedestrian_crossing_human_control_historic        NVARCHAR(100),
    pedestrian_crossing_physical_facilities_historic  NVARCHAR(100),
    pedestrian_crossing                               NVARCHAR(100),
    light_conditions                                  NVARCHAR(100),
    weather_conditions                                NVARCHAR(100),
    road_surface_conditions                           NVARCHAR(100),
    special_conditions_at_site                        NVARCHAR(100),
    carriageway_hazards_historic                      NVARCHAR(100),
    carriageway_hazards                               NVARCHAR(100),
    urban_or_rural_area                               NVARCHAR(100),
    did_police_officer_attend_scene_of_collision      NVARCHAR(100),
    trunk_road_flag                                   NVARCHAR(100),
    lsoa_of_collision_location                        NVARCHAR(100),
    enhanced_collision_severity                       NVARCHAR(100),
    collision_injury_based                            NVARCHAR(100),
    collision_adjusted_serious                        NVARCHAR(100),
    collision_adjusted_slight                         NVARCHAR(100)
);
GO

CREATE TABLE ods.road_casualty (
    collision_index                      NVARCHAR(100),
    collision_year                       NVARCHAR(100),
    collision_ref_no                     NVARCHAR(100),
    vehicle_reference                    NVARCHAR(100),
    casualty_reference                   NVARCHAR(100),
    casualty_class                       NVARCHAR(100),
    sex_of_casualty                      NVARCHAR(100),
    age_of_casualty                      NVARCHAR(100),
    age_band_of_casualty                 NVARCHAR(100),
    casualty_severity                    NVARCHAR(100),
    pedestrian_location                  NVARCHAR(100),
    pedestrian_movement                  NVARCHAR(100),
    car_passenger                        NVARCHAR(100),
    bus_or_coach_passenger               NVARCHAR(100),
    pedestrian_road_maintenance_worker   NVARCHAR(100),
    casualty_type                        NVARCHAR(100),
    casualty_imd_decile                  NVARCHAR(100),
    lsoa_of_casualty                     NVARCHAR(100),
    enhanced_casualty_severity           NVARCHAR(100),
    casualty_injury_based                NVARCHAR(100),
    casualty_adjusted_serious            NVARCHAR(100),
    casualty_adjusted_slight             NVARCHAR(100),
    casualty_distance_banding            NVARCHAR(100),
    escooter_flag                        NVARCHAR(100)
);
GO

CREATE TABLE ods.road_vehicle (
    collision_index                               NVARCHAR(100),
    collision_year                                NVARCHAR(100),
    collision_ref_no                              NVARCHAR(100),
    vehicle_reference                             NVARCHAR(100),
    vehicle_type                                  NVARCHAR(100),
    towing_and_articulation                       NVARCHAR(100),
    vehicle_manoeuvre_historic                    NVARCHAR(100),
    vehicle_manoeuvre                             NVARCHAR(100),
    vehicle_direction_from                        NVARCHAR(100),
    vehicle_direction_to                          NVARCHAR(100),
    vehicle_location_restricted_lane_historic     NVARCHAR(100),
    vehicle_location_restricted_lane              NVARCHAR(100),
    junction_location                             NVARCHAR(100),
    skidding_and_overturning                      NVARCHAR(100),
    hit_object_in_carriageway                     NVARCHAR(100),
    vehicle_leaving_carriageway                   NVARCHAR(100),
    hit_object_off_carriageway                    NVARCHAR(100),
    first_point_of_impact                         NVARCHAR(100),
    vehicle_left_hand_drive                       NVARCHAR(100),
    journey_purpose_of_driver_historic            NVARCHAR(100),
    journey_purpose_of_driver                     NVARCHAR(100),
    sex_of_driver                                 NVARCHAR(100),
    age_of_driver                                 NVARCHAR(100),
    age_band_of_driver                            NVARCHAR(100),
    engine_capacity_cc                            NVARCHAR(100),
    propulsion_code                               NVARCHAR(100),
    age_of_vehicle                                NVARCHAR(100),
    generic_make_model                            NVARCHAR(100),
    driver_imd_decile                             NVARCHAR(100),
    lsoa_of_driver                                NVARCHAR(100),
    escooter_flag                                 NVARCHAR(100),
    driver_distance_banding                       NVARCHAR(100)
);
GO

 