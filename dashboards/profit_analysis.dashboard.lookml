- dashboard: profit_analysis
  title: profit_analysis
  layout: newspaper
  preferred_viewer: dashboards-next
  description: ''
  preferred_slug: OT7qLvwmTiYLh7FfaYKZL6
  elements:
  - title: Monthly Profit Trend
    name: Monthly Profit Trend
    model: New_Sales_Analysis_Dashboard
    explore: sales_details
    type: looker_grid
    fields: [month-trunc_of_order_date, sum_of_total_profit]
    sorts: [sum_of_total_profit desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: dimension
      label: month-trunc_of_order_date
      type: month-trunc
      _kind_hint: dimension
      based_on: sales_details.order_date
      _type_hint: number
      dimension: month-trunc_of_order_date
      expression: extract_months(${sales_details.order_date})
    - category: measure
      label: sum_of_total_profit
      type: sum
      _kind_hint: measure
      based_on: sales_details.total_profit
      _type_hint: number
      measure: sum_of_total_profit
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
    y_axes: [{label: month-trunc_order_date, orientation: left, series: [{axisId: month-trunc_order_date,
            id: month-trunc_order_date, name: month-trunc_order_date}], showLabels: true,
        showValues: true, valueFormat: '0,"k"', unpinAxis: false, tickDensity: default,
        tickDensityCustom: 5, type: linear}, {label: sum_total_profit, orientation: left,
        series: [{axisId: sum_total_profit, id: sum_total_profit, name: sum_total_profit}],
        showLabels: true, showValues: true, valueFormat: '0,"k"', unpinAxis: false,
        tickDensity: default, tickDensityCustom: 5, type: linear}]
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
  - title: Profit by category
    name: Profit by category
    model: New_Sales_Analysis_Dashboard
    explore: sales_details
    type: looker_column
    fields: [sales_details.category, sales_details.sub_category, sum_of_total_profit]
    sorts: [sum_of_total_profit desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: measure
      label: sum_of_total_profit
      type: sum
      _kind_hint: measure
      based_on: sales_details.total_profit
      _type_hint: number
      measure: sum_of_total_profit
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
    y_axes: [{label: sum_total_profit, orientation: left, series: [{axisId: sum_total_profit,
            id: sum_total_profit, name: sum_total_profit}], showLabels: true, showValues: true,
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
  - title: Profit margin % over time
    name: Profit margin % over time
    model: New_Sales_Analysis_Dashboard
    explore: sales_details
    type: looker_column
    fields: [month-trunc_of_order_date, avg_of_profit_margin]
    sorts: [month-trunc_of_order_date desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: dimension
      label: month-trunc_of_order_date
      type: month-trunc
      _kind_hint: dimension
      based_on: sales_details.order_date
      _type_hint: number
      dimension: month-trunc_of_order_date
      expression: extract_months(${sales_details.order_date})
    - category: measure
      label: avg_of_profit_margin
      type: avg
      _kind_hint: measure
      based_on: sales_details.profit_margin
      _type_hint: number
      measure: avg_of_profit_margin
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
    y_axes: [{label: month-trunc_order_date, orientation: left, series: [{axisId: month-trunc_order_date,
            id: month-trunc_order_date, name: month-trunc_order_date}], showLabels: true,
        showValues: true, valueFormat: '0,"k"', unpinAxis: false, tickDensity: default,
        tickDensityCustom: 5, type: linear}, {label: avg_profit_margin, orientation: left,
        series: [{axisId: avg_profit_margin, id: avg_profit_margin, name: avg_profit_margin}],
        showLabels: true, showValues: true, valueFormat: '0,"k"', unpinAxis: false,
        tickDensity: default, tickDensityCustom: 5, type: linear}]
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
  - title: Top 10 products
    name: Top 10 products
    model: New_Sales_Analysis_Dashboard
    explore: sales_details
    type: looker_column
    fields: [sales_details.product_name, sum_of_total_profit]
    sorts: [sum_of_total_profit desc 0]
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: measure
      label: sum_of_total_profit
      type: sum
      _kind_hint: measure
      based_on: sales_details.total_profit
      _type_hint: number
      measure: sum_of_total_profit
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
    y_axes: [{label: sum_total_profit, orientation: left, series: [{axisId: sum_total_profit,
            id: sum_total_profit, name: sum_total_profit}], showLabels: true, showValues: true,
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
