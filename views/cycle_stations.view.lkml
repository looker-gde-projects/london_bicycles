# The name of this view in Looker is "Cycle Stations"
view: cycle_stations {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `bigquery-public-data.london_bicycles.cycle_stations` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Bikes Count" in Explore.

  dimension: bikes_count {
    type: number
    sql: ${TABLE}.bikes_count ;;
  }

  dimension: docks_count {
    type: number
    sql: ${TABLE}.docks_count ;;
  }

  dimension: id {
    type: number
    sql: ${TABLE}.id ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: install {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.install_date ;;
  }

  dimension: installed {
    type: yesno
    sql: ${TABLE}.installed ;;
  }

  dimension: latitude {
    type: number
    sql: ${TABLE}.latitude ;;
  }

  dimension: locked {
    type: string
    sql: ${TABLE}.locked ;;
  }

  dimension: longitude {
    type: number
    sql: ${TABLE}.longitude ;;
  }

  dimension: name {
    type: string
    sql: ${TABLE}.name ;;
  }

  dimension: nb_empty_docks {
    type: number
    sql: ${TABLE}.nbEmptyDocks ;;
  }

  dimension_group: removal {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.removal_date ;;
  }

  dimension: temporary {
    type: yesno
    sql: ${TABLE}.temporary ;;
  }

  dimension: terminal_name {
    type: string
    sql: ${TABLE}.terminal_name ;;
  }
  measure: count {
    type: count
    drill_fields: [terminal_name, name]
  }
}
