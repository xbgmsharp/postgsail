```mermaid
erDiagram
    api_logbook {
        text _from 
        double_precision _from_lat 
        double_precision _from_lng 
        integer _from_moorage_id 
        timestamp_with_time_zone _from_time 
        text _to 
        double_precision _to_lat 
        double_precision _to_lng 
        integer _to_moorage_id 
        timestamp_with_time_zone _to_time 
        boolean active 
        double_precision avg_speed 
        timestamp_with_time_zone created_at 
        numeric distance 
        interval duration 
        jsonb extra 
        integer id 
        double_precision max_speed 
        double_precision max_wind_speed 
        text name 
        text notes 
        tgeogpoint trip 
        tfloat trip_awa 
        tfloat trip_aws 
        tfloat trip_batt_charge 
        tfloat trip_batt_voltage 
        tfloat trip_cog 
        tfloat trip_depth 
        tfloat trip_heading 
        tfloat trip_hum_out 
        ttext trip_notes 
        tfloat trip_pres_out 
        tfloat trip_sog 
        tfloat trip_solar_power 
        tfloat trip_solar_voltage 
        ttext trip_status 
        tfloat trip_tank_level 
        tfloat trip_temp_out 
        tfloat trip_temp_water 
        tfloat trip_twd 
        tfloat trip_tws 
        timestamp_with_time_zone updated_at 
        jsonb user_data 
        text vessel_id 
    }

    api_metadata {
        boolean active 
        boolean active 
        jsonb available_keys 
        jsonb available_keys 
        double_precision beam 
        jsonb configuration 
        jsonb configuration 
        timestamp_with_time_zone created_at 
        timestamp_with_time_zone first_metric 
        timestamp_with_time_zone first_metric 
        double_precision height 
        inet ip 
        inet ip 
        double_precision length 
        text mmsi 
        text mmsi 
        text name 
        text platform 
        text plugin_version 
        numeric ship_type 
        numeric ship_type 
        text signalk_version 
        timestamp_with_time_zone time 
        timestamp_with_time_zone time 
        timestamp_with_time_zone updated_at 
        jsonb user_data 
        jsonb user_data 
        text vessel_id 
        text vessel_id 
    }

    api_metrics {
        double_precision anglespeedapparent 
        text client_id 
        double_precision courseovergroundtrue 
        double_precision latitude 
        double_precision longitude 
        jsonb metrics 
        double_precision speedoverground 
        text status 
        timestamp_with_time_zone time 
        text vessel_id 
        double_precision windspeedapparent 
    }

    api_moorages {
        text country 
        timestamp_with_time_zone created_at 
        geography geog 
        boolean home_flag 
        integer id 
        double_precision latitude 
        double_precision longitude 
        text name 
        jsonb nominatim 
        text notes 
        jsonb overpass 
        integer stay_code 
        timestamp_with_time_zone updated_at 
        jsonb user_data 
        text vessel_id 
    }

    api_stays {
        boolean active 
        timestamp_with_time_zone arrived 
        timestamp_with_time_zone created_at 
        timestamp_with_time_zone departed 
        interval duration 
        geography geog 
        integer id 
        double_precision latitude 
        double_precision longitude 
        integer moorage_id 
        text name 
        text notes 
        integer stay_code 
        timestamp_with_time_zone updated_at 
        jsonb user_data 
        text vessel_id 
    }

    api_stays_at {
        timestamp_with_time_zone created_at 
        text description 
        text icon 
        integer parent_code 
        integer stay_code 
        timestamp_with_time_zone updated_at 
        text vessel_id 
    }

    auth_accounts {
        timestamp_with_time_zone connected_at 
        timestamp_with_time_zone created_at 
        citext email 
        text first 
        text last 
        text pass 
        jsonb preferences 
        name role 
        timestamp_with_time_zone updated_at 
        text user_id 
    }

    auth_otp {
        text otp_pass 
        timestamp_with_time_zone otp_timestamp 
        smallint otp_tries 
        citext user_email 
    }

    auth_vessels {
        timestamp_with_time_zone created_at 
        numeric mmsi 
        text name 
        citext owner_email 
        name role 
        timestamp_with_time_zone updated_at 
        text vessel_id 
    }

    public_process_queue {
        text channel 
        bigint id 
        text payload 
        timestamp_with_time_zone processed 
        text ref_id 
        timestamp_with_time_zone stored 
    }

    api_logbook }o--|| api_metadata : ""
    api_logbook }o--|| api_moorages : ""
    api_logbook }o--|| api_moorages : ""
    _timescaledb_internal__hyper_1_1_chunk }o--|| api_metadata : ""
    _timescaledb_internal__hyper_1_2_chunk }o--|| api_metadata : ""
    api_metadata |o--|| auth_vessels : ""
    api_metrics }o--|| api_metadata : ""
    api_moorages }o--|| api_metadata : ""
    api_stays }o--|| api_metadata : ""
    api_stays_at }o--|| api_metadata : ""
    api_moorages }o--|| api_stays_at : ""
    api_stays }o--|| api_moorages : ""
    api_stays }o--|| api_stays_at : ""
    api_stays_at }o--|| api_stays_at : ""
    auth_otp |o--|| auth_accounts : ""
    auth_vessels }o--|| auth_accounts : ""
```