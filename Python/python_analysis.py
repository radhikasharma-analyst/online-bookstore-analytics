import pandas as pd
import matplotlib.pyplot as plt
import mysql.connector

# database connection
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="1234",
    database="online_bookstore"
)
# load tables
query = "SELECT * FROM orders"

orders = pd.read_sql(query, conn)

print(orders.head())
# merging the data
books = pd.read_sql("SELECT * FROM books", conn)

merged = orders.merge(books, on='book_id')

merged['revenue'] = merged['quantity'] * merged['price']

# data visualisation
# (monthly revenue chart)
monthly = merged.groupby('order_date')['revenue'].sum()

monthly.plot(kind='line')

plt.title("Monthly Revenue")
plt.xlabel("Date")
plt.ylabel("Revenue")

plt.show()

# top genre chart
genre_sales = merged.groupby('genre')['revenue'].sum()

genre_sales.plot(kind='bar')

plt.title("Revenue by Genre")

plt.show()

