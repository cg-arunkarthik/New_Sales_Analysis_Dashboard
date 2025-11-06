view: sales_super {
  sql_table_name: `cg-acis-ind-sandbox.super.sales_super` ;;

  dimension: Order_ID {
    label: "Order ID"
    type: number
    sql: ${TABLE}.Order_ID ;;
  }
  dimension: Customer_Name {
    label: "Customer Name"
    type: string
    sql: ${TABLE}.Customer_Name ;;
  }
  dimension: Category {
    label: "Category"
    type: string
    sql: ${TABLE}.Category ;;
  }
  dimension: Sub_Category {
    label: "Sub Category"
    type: string
    sql: ${TABLE}.Sub_Category ;;
  }
  dimension: Product_Name {
    label: "Product Name"
    type: string
    sql: ${TABLE}.Product_Name ;;
  }
  measure: Sales {
    label: "Sales"
    type: sum
    sql: ${TABLE}.Sales ;;
  }
  dimension: Profit {
    label: "Profit"
    type: number
    sql: ${TABLE}.Profit ;;
  }
}