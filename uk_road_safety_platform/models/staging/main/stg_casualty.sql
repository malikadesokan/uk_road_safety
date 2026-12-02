WITH casualty_data AS (
    SELECT * FROM {{ source('DfT', 'casualties_data') }}
),

cleaned AS(
    SELECT 
        CAST(TRIM(collision_index) AS STRING) AS collision_index,
        CAST(TRIM(collision_year) AS STRING) AS collision_year,
        CAST(TRIM(collision_ref_no) AS STRING) AS collision_ref_no,
        CAST(TRIM(vehicle_reference) AS STRING) AS vehicle_ref,
        CAST(TRIM(casualty_reference) AS STRING) AS casualty_ref,
        CAST(TRIM(casualty_class) AS INT64) AS casualty_class,
        CAST(TRIM(sex_of_casualty) AS INT64) AS gender,
        CAST(TRIM(age_of_casualty) AS INT64) AS age,
        CAST(TRIM(age_band_of_casualty) AS INT64) AS age_band,
        CAST(TRIM(casualty_severity) AS INT64) AS casualty_severity,
        CAST(TRIM(pedestrian_location) AS INT64) AS pedestrian_location,
        CAST(TRIM(pedestrian_movement) AS INT64) AS pedestrian_movement,
        CAST(TRIM(car_passenger) AS INT64) AS car_passenger,
        CAST(TRIM(bus_or_coach_passenger) AS INT64) AS bus_coach_passenger,
        CAST(TRIM(pedestrian_road_maintenance_worker) AS INT64) AS maintenance_worker,
        CAST(TRIM(casualty_type) AS INT64) AS casualty_type,
        CAST(TRIM(casualty_imd_decile) AS INT64) AS casualty_imd_decile,
        CAST(TRIM(lsoa_of_casualty) AS STRING) AS lsoa_of_casualty,
        CAST(TRIM(enhanced_casualty_severity) AS INT64) AS enhanced_casualty_severity,
        CAST(TRIM(casualty_injury_based) AS INT64) AS casualty_injury_based,
        CAST(TRIM(casualty_adjusted_severity_serious) AS NUMERIC) AS casualty_adjusted_severity_serious,
        CAST(TRIM(casualty_adjusted_severity_slight) AS NUMERIC) AS casualty_adjusted_severity_slight,
        CAST(TRIM(casualty_distance_banding) AS INT64) AS casualty_distance_banding,
        CAST(TRIM(escooter_flag) AS INT64) AS escooter_flag
    FROM casualty_data
)

SELECT * FROM cleaned