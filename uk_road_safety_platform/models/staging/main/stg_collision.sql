WITH collision AS (
    SELECT * FROM {{ source('DfT', 'collision_data') }}
),

/* 
Lookup Tables
*/


cleaned AS(
    SELECT
    CAST(TRIM(collision_index) AS STRING) AS collision_index,
    CAST(TRIM(collision_year) AS STRING) AS collision_year,
    CAST(TRIM(collision_ref_no) AS STRING) AS collision_ref_no,
    CAST(TRIM(location_easting_osgr) AS INT64) AS location_easting_osgr,
    CAST(TRIM(location_northing_osgr) AS INT64) AS location_northing_osgr,
    CAST(TRIM(longitude) AS NUMERIC) AS longitude,
    CAST(TRIM(latitude) AS NUMERIC) AS latitude,
    CAST(TRIM(police_force) AS STRING) AS police_force,
    CAST(TRIM(collision_severity) AS INT64) AS collision_severity,
    CAST(TRIM(number_of_vehicles) AS INT64) AS no_of_vehicles,
    CAST(TRIM(number_of_casualties) AS INT64) AS no_of_casualties,
    CAST(TRIM(date) AS DATE) AS collision_date,
    CAST(TRIM(day_of_week) AS INT64) AS weekday,
    CAST(TRIM(time) as STRING) AS collision_time,
    CAST(TRIM(local_authority_district) AS STRING) AS local_authority_district,
    CAST(TRIM(local_authority_ons_district) AS STRING) AS local_authority_ons_district,
    CAST(TRIM(local_authority_highway) AS STRING) AS local_authority_highway,
    CAST(TRIM(local_authority_highway_current) AS STRING) AS local_authority_highway_current,
    CAST(TRIM(first_road_class) AS INT64) AS first_road_class,
    CAST(TRIM(first_road_number) AS INT64) AS first_road_number,
    CAST(TRIM(road_type) AS INT64) AS road_type,
    CAST(TRIM(speed_limit) AS INT64) AS speed_limit,
    CAST(TRIM(junction_detail_historic) AS INT64) AS junction_detail_historic,
    CAST(TRIM(junction_detail) AS INT64) AS junction_detail,
    CAST(TRIM(junction_control) AS INT64) AS junction_control,
    CAST(TRIM(second_road_class) AS INT64) AS second_road_class,
    CAST(TRIM(second_road_number) AS INT64) AS second_road_number,
    CAST(TRIM(pedestrian_crossing_human_control_historic) AS INT64) AS pedestrian_crossing_human_control_historic,
    CAST(TRIM(pedestrian_crossing_physical_facilities_historic) AS INT64) AS pedestrian_crossing_physical_facilities_historic,
    CAST(TRIM(pedestrian_crossing) AS INT64) AS pedestrian_crossing,
    CAST(TRIM(light_conditions) AS INT64) AS light_conditions,
    CAST(TRIM(weather_conditions) AS INT64) AS weather_conditions,
    CAST(TRIM(road_surface_conditions) AS INT64) AS road_surface_conditions,
    CAST(TRIM(special_conditions_at_site) AS INT64) AS special_conditions_at_site,
    CAST(TRIM(carriageway_hazards_historic) AS INT64) AS carriageway_hazards_historic,
    CAST(TRIM(carriageway_hazards) AS INT64) AS carriageway_hazards,
    CAST(TRIM(urban_or_rural_area) AS INT64) AS urban_or_rural_area,
    CAST(TRIM(did_police_officer_attend_scene_of_accident) AS INT64) AS did_police_officer_attend_scene_of_accident,
    CAST(TRIM(trunk_road_flag) AS INT64) AS trunk_road_flag,
    CAST(TRIM(lsoa_of_accident_location) AS STRING) AS lsoa_of_accident_location,
    CAST(TRIM(enhanced_severity_collision) AS INT64) AS enhanced_severity_collision,
    CAST(TRIM(collision_injury_based) AS INT64) AS collision_injury_based,
    CAST(TRIM(collision_adjusted_severity_serious) AS INT64) AS collision_adjusted_severity_serious,
    CAST(TRIM(collision_adjusted_severity_slight) AS INT64) AS collision_adjusted_severity_slight
    FROM collision
    
)


SELECT * FROM cleaned