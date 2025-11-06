view: sales_details {
  derived_table: {
    sql: SELECT

    s.Category AS category,

    s.Sub_Category AS sub_category,

    s.Product_Name AS product_name,

    s.Customer_Name AS customer_name,

    o.Customer_ID AS customer_id,

    o.Order_ID AS order_id,

    o.order_date,

    o.Ship_Date AS ship_date,

    COUNT(DISTINCT o.Order_ID) AS total_orders,

    SUM(o.Quantity) AS total_quantity,

    SUM(s.Sales) AS total_sales,

    SUM(s.Profit) AS total_profit,

    ROUND(SAFE_DIVIDE(SUM(s.Profit), SUM(s.Sales)) * 100, 2) AS profit_margin,

    COUNT(DISTINCT o.Customer_ID) AS unique_customers,

    o.Ship_Mode AS ship_mode

FROM 

    `super.orders_super` AS o

INNER JOIN 

    `super.sales_super` AS s

    ON o.Order_ID = s.Order_ID

-- Uncomment the WHERE clause to filter for the last 1 year

-- WHERE o.Order_Date >>= DATE_SUB(CURRENT_DATE(), INTERVAL 1 YEAR)

GROUP BY

    s.Category,

    s.Sub_Category,

    s.Product_Name,

    s.Customer_Name,

    o.Customer_ID,

    o.Order_ID,

    o.order_date,

    o.Ship_Mode,

    o.Ship_Date

    

ORDER BY

    order_Date ;;
  }

  dimension: category {
    label: "category"
    type: string
    sql: ${TABLE}.category ;;
  }
  dimension: sub_category {
    label: "sub_category"
    type: string
    sql: ${TABLE}.sub_category ;;
  }
  dimension: product_name {
    label: "product_name"
    type: string
    sql: ${TABLE}.product_name ;;
  }
  dimension: customer_name {
    label: "customer_name"
    type: string
    sql: ${TABLE}.customer_name ;;
  }
  dimension: customer_id {
    label: "customer_id"
    type: string
    sql: ${TABLE}.customer_id ;;
  }
  dimension: order_id {
    label: "order_id"
    type: number
    sql: ${TABLE}.order_id ;;
  }
  dimension: order_date {
    label: "order_date"
    type: date
    sql: ${TABLE}.order_date ;;
  }
  dimension: ship_date {
    label: "ship_date"
    type: date
    sql: ${TABLE}.ship_date ;;
  }
  dimension: total_orders {
    label: "total_orders"
    type: number
    sql: ${TABLE}.total_orders ;;
  }
  dimension: total_quantity {
    label: "total_quantity"
    type: number
    sql: ${TABLE}.total_quantity ;;
  }
  measure: total_sales {
    label: "total_sales"
    type: sum
    sql: ${TABLE}.total_sales ;;
  }
  measure: total_profit {
    label: "total_profit"
    type: sum
    sql: ${TABLE}.total_profit ;;
  }
  dimension: profit_margin {
    label: "profit_margin"
    type: number
    sql: ${TABLE}.profit_margin ;;
  }
  measure: unique_customers {
    label: "unique_customers"
    type: sum
    sql: ${TABLE}.unique_customers ;;
  }
  dimension: ship_mode {
    label: "ship_mode"
    type: string
    sql: ${TABLE}.ship_mode ;;
  }
  measure: Avg_Sales {
    label: "Avg Sales"
    type: number
    sql: SUM(${total_sales}) / NULLIF(COUNT(${customer_id}), 0);;
  }
}