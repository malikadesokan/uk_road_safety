WITH vehicle_data AS (
    SELECT * FROM {{ source('DfT','vehicle_data') }}
),

cleaned AS(
    SELECT 
    CAST(TRIM(collision_index) AS STRING) AS collision_index,
    CAST(TRIM(collision_year) AS STRING) AS collision_year,
    CAST(TRIM(collision_ref_no) AS STRING) AS collision_ref_no,
    CAST(TRIM(vehicle_reference) AS STRING) AS vehicle_ref_no,
    CAST(TRIM(vehicle_type) AS STRING) AS vehicle_type,
    CAST(TRIM(towing_and_articulation) AS INT64) AS tow_and_articulation,
    CAST(TRIM(vehicle_manoeuvre_historic) AS INT64) AS historic_vehicle_manoeuvre,
    CAST(TRIM(vehicle_manoeuvre) AS INT64) AS vehicle_manoeuvre,
    CAST(TRIM(vehicle_direction_from) AS INT64) AS direction_from,
    CAST(TRIM(vehicle_direction_to) AS INT64) AS direction_to,
    CAST(TRIM(vehicle_location_restricted_lane_historic) AS INT64) AS historic_vehicle_location_restricted_lane,
    CAST(TRIM(vehicle_location_restricted_lane) AS INT64) AS vehicle_location_restricted_lane,
    CAST(TRIM(junction_location) AS INT64) AS junction_location,
    CAST(TRIM(skidding_and_overturning) AS INT64) AS skidding_overturning,
    CAST(TRIM(hit_object_in_carriageway) AS INT64) AS hit_object_in_carriageway,
    CAST(TRIM(vehicle_leaving_carriageway) AS INT64) AS vehicle_leaving_carriageway,
    CAST(TRIM(hit_object_off_carriageway) AS INT64) AS hit_object_off_carriageway,
    CAST(TRIM(first_point_of_impact) AS INT64) AS first_point_of_impact,
    CAST(TRIM(vehicle_left_hand_drive) AS INT64) AS left_hand_vehicle,
    CAST(TRIM(journey_purpose_of_driver_historic) AS INT64) AS historic_journey_purpose,
    CAST(TRIM(journey_purpose_of_driver) AS INT64) AS journey_purpose,
    CAST(TRIM(sex_of_driver) AS INT64) AS driver_gender,
    CAST(TRIM(age_of_driver) AS INT64) AS driver_age,
    CAST(TRIM(age_band_of_driver) AS INT64) AS driver_age_band,
    CAST(TRIM(engine_capacity_cc) AS INT64) AS engine_capacity,
    CAST(TRIM(propulsion_code) AS INT64) AS propulsion_code,
    CAST(TRIM(age_of_vehicle) AS INT64) AS vehicle_age,
    CAST(TRIM(generic_make_model) AS STRING) AS vehicle_model,
    CAST(TRIM(driver_imd_decile) AS INT) AS driver_imd_decile,
    CAST(TRIM(lsoa_of_driver) AS STRING) AS driver_lsoa,
    CAST(TRIM(escooter_flag) AS INT64) AS escooter_flag,
    CAST(TRIM(driver_distance_banding) AS INT64) AS distance_banding

    FROM vehicle_data

)

SELECT * FROM cleaned