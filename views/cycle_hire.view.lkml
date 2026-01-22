# The name of this view in Looker is "Cycle Hire"
view: cycle_hire {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `bigquery-public-data.london_bicycles.cycle_hire` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Bike ID" in Explore.

  dimension: bike_id {
    type: number
    sql: ${TABLE}.bike_id ;;
  }

  dimension: bike_model {
    type: string
    sql: ${TABLE}.bike_model ;;
  }

  dimension: duration {
    type: number
    description: "Duration of the bike trip in seconds."
    sql: ${TABLE}.duration ;;
  }

  dimension: duration_ms {
    type: number
    description: "Duration of the bike trip in milliseconds."
    sql: ${TABLE}.duration_ms ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: end {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.end_date ;;
  }

  dimension: end_station_id {
    type: number
    sql: ${TABLE}.end_station_id ;;
  }

  dimension: end_station_logical_terminal {
    type: number
    sql: ${TABLE}.end_station_logical_terminal ;;
  }

  dimension: end_station_name {
    type: string
    sql: ${TABLE}.end_station_name ;;
  }

  dimension: end_station_priority_id {
    type: number
    sql: ${TABLE}.end_station_priority_id ;;
  }

  dimension: rental_id {
    type: number
    sql: ${TABLE}.rental_id ;;
  }

  dimension_group: start {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.start_date ;;
  }

  dimension: start_station_id {
    type: number
    sql: ${TABLE}.start_station_id ;;
  }

  dimension: start_station_logical_terminal {
    type: number
    sql: ${TABLE}.start_station_logical_terminal ;;
  }

  dimension: start_station_name {
    type: string
    sql: ${TABLE}.start_station_name ;;
  }
  measure: count {
    type: count
    drill_fields: [start_station_name, end_station_name]
  }
}
