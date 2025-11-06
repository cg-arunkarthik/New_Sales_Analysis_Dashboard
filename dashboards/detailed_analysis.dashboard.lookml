- dashboard: detailed_analysis
  title: detailed_analysis
  layout: newspaper
  preferred_viewer: dashboards-next
  description: ''
  preferred_slug: OT7qLvwmTiYLh7FfaYKZL6
  elements:
  - title: Avg Delivery time by ship mode
    name: Avg Delivery time by ship mode
    model: New_Sales_Analysis_Dashboard
    explore: orders_super
    type: looker_grid
    fields: [sum_of_Delivery_days, orders_super.Ship_Date, orders_super.Ship_Mode]
    sorts: [sum_of_Delivery_days desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: measure
      label: sum_of_Delivery_days
      type: sum
      _kind_hint: measure
      based_on: orders_super.Delivery_days
      _type_hint: number
      measure: sum_of_Delivery_days
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: true
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: '#808080'
    y_axes: [{label: sum_Delivery_days, orientation: left, series: [{axisId: sum_Delivery_days,
            id: sum_Delivery_days, name: sum_Delivery_days}], showLabels: true, showValues: true,
        valueFormat: '0,"k"', unpinAxis: false, tickDensity: default, tickDensityCustom: 5,
        type: linear}]
    x_axis_zoom: true
    y_axis_zoom: true
    label_value_format: '#,##0'
    series_colors:
      series_field: '#235391'
    column_spacing_ratio: 0
    defaults_version: 1
    listen: {}
    row: 0
    col: 0
    width: 12
    height: 7
  - title: Customer distribution by sub-category
    name: Customer distribution by sub-category
    model: New_Sales_Analysis_Dashboard
    explore: orders_super
    type: looker_grid
    fields: [count_of_Customer_ID, sales_super.Sub_Category]
    sorts: [count_of_Customer_ID desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: measure
      label: count_of_Customer_ID
      type: count
      _kind_hint: measure
      based_on: orders_super.Customer_ID
      _type_hint: number
      measure: count_of_Customer_ID
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: true
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: '#808080'
    y_axes: [{label: count_Customer_ID, orientation: left, series: [{axisId: count_Customer_ID,
            id: count_Customer_ID, name: count_Customer_ID}], showLabels: true, showValues: true,
        valueFormat: '0,"k"', unpinAxis: false, tickDensity: default, tickDensityCustom: 5,
        type: linear}]
    x_axis_zoom: true
    y_axis_zoom: true
    label_value_format: '#,##0'
    series_colors:
      series_field: '#235391'
    column_spacing_ratio: 0
    defaults_version: 1
    listen: {}
    row: 0
    col: 0
    width: 12
    height: 7
  - title: Order by category
    name: Order by category
    model: New_Sales_Analysis_Dashboard
    explore: orders_super
    type: looker_column
    fields: [count_of_Order_ID, sales_super.Sub_Category]
    sorts: [count_of_Order_ID desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: measure
      label: count_of_Order_ID
      type: count
      _kind_hint: measure
      based_on: orders_super.Order_ID
      _type_hint: number
      measure: count_of_Order_ID
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: true
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: '#808080'
    y_axes: [{label: count_Order_ID, orientation: left, series: [{axisId: count_Order_ID,
            id: count_Order_ID, name: count_Order_ID}], showLabels: true, showValues: true,
        valueFormat: '0,"k"', unpinAxis: false, tickDensity: default, tickDensityCustom: 5,
        type: linear}]
    x_axis_zoom: true
    y_axis_zoom: true
    label_value_format: '#,##0'
    series_colors:
      series_field: '#235391'
    column_spacing_ratio: 0
    defaults_version: 1
    listen: {}
    row: 0
    col: 0
    width: 12
    height: 7
  - title: Top 10 products by quantity
    name: Top 10 products by quantity
    model: New_Sales_Analysis_Dashboard
    explore: orders_super
    type: looker_column
    fields: [sales_super.Product_Name, sum_of_Quantity]
    sorts: [sum_of_Quantity desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: measure
      label: sum_of_Quantity
      type: sum
      _kind_hint: measure
      based_on: orders_super.Quantity
      _type_hint: number
      measure: sum_of_Quantity
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: true
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: '#808080'
    y_axes: [{label: sum_Quantity, orientation: left, series: [{axisId: sum_Quantity,
            id: sum_Quantity, name: sum_Quantity}], showLabels: true, showValues: true,
        valueFormat: '0,"k"', unpinAxis: false, tickDensity: default, tickDensityCustom: 5,
        type: linear}]
    x_axis_zoom: true
    y_axis_zoom: true
    label_value_format: '#,##0'
    series_colors:
      series_field: '#235391'
    column_spacing_ratio: 0
    defaults_version: 1
    listen: {}
    row: 0
    col: 0
    width: 12
    height: 7
