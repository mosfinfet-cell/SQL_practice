#Question Link: https://datalemur.com/questions/best-selling-products 

/* 
Problem Understanding

  We are given two tables:
  
      products -> Contains product metadata (product_id, product_name, category_name)
      
      product_sales -> Contains performance metrics (sales_quantity, rating)

Objective:

  For each category, return the best-selling product, where:

      Primary criteria -> Highest sales_quantity
      
      Tie-breaker -> Highest rating
      
      Output -> category_name, product_name
      
      Sorted by category_name, then product_name

Solution: 
      Join products with product_sales

      Use a window function (RANK) partitioned by category_name
      
      Order within each category by:
      
      sales_quantity DESC
      
      rating DESC

Filter for rank = 1
*/

With best_selling_product as (
  select 
    P.product_id, 
    P.product_name, 
    P.category_name, 
    rank() over(partition by P.category_name 
                order by PS.sales_quantity desc, PS.rating desc ) as rank
  FROM products P
  join product_sales PS 
  on P.product_id = PS.product_id
)

SELECT
  category_name, 
  product_name
FROM best_selling_product 
where rank < 2
order by category_name, product_name
 


