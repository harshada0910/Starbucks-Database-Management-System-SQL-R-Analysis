install.packages("dplyr")
install.packages("readr")
library(dplyr)
library(readr)
library(ggplot2)
library(plotly)
customer_prj <- read_csv("C:/Users/Lenovo/Downloads/customer_prj_202504221114.csv")
orders_prj <- read_csv("C:/Users/Lenovo/Downloads/orders_prj_202504221139.csv")
store_prj <- read_csv("C:/Users/Lenovo/Downloads/store_prj_202504221115.csv")
menuitems_prj <- read_csv("C:/Users/Lenovo/Downloads/menuitems_prj_202504221114.csv")
payment_prj <- read_csv("C:/Users/Lenovo/Downloads/payment_prj_202504221114.csv")
employee_prj <- read_csv("C:/Users/Lenovo/Downloads/employee_prj_202504221113.csv")
loyaltyacc_prj <- read_csv("C:/Users/Lenovo/Downloads/loyaltyacc_prj_202504221113.csv")

head(customer_prj)
head(orders_prj)
result <- orders_prj %>%
  inner_join(customer_prj, by = "cust_id") %>%
  inner_join(menuitems_prj, by = "item_id") %>%
  inner_join(payment_prj, by = "payment_id") %>%
  group_by(name, item_name) %>%
  summarise(total_spent = sum(amount), .groups = "drop") %>%
  arrange(desc(total_spent))

plot_ly(
  data = result,
  x = ~item_name,
  y = ~total_spent,
  color = ~name,
  colors = c("Alice" = "coral", 
             "Bob" = "goldenrod", 
             "Clara" = "forestgreen", 
             "David" = "cyan", 
             "Ella" = "steelblue", 
             "Frank" = "orchid"),
  type = 'bar'
) %>%
  layout(
    title = "Total Amount Spent on Each Menu Item by Customer",
    xaxis = list(title = "Menu Item"),
    yaxis = list(title = "Total Spent"),
    legend = list(title = list(text = "Customer"))
  )