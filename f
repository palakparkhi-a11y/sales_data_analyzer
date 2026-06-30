import pandas as pd
import matplotlib.pyplot as plt


data = {
    "Date": ["2026-01-05", "2026-01-10", "2026-02-03", "2026-02-15"],
    "Product": ["Laptop", "Mouse", "Keyboard", "Headphones"],
    "Category": ["Electronics", "Accessories", "Accessories", "Electronics"],
    "Quantity": [5, 20, 10, 15],
    "Price": [50000, 500, 1000, 1500]
}

df = pd.DataFrame(data)

df.to_csv("sales_data.csv", index=False)

print("CSV file created successfully!")

# Load Data
df = pd.read_csv("sales_data.csv")

# Convert Date column
df["Date"] = pd.to_datetime(df["Date"])

# Create Revenue Column
df["Revenue"] = df["Quantity"] * df["Price"]

print("=" * 50)
print("SALES DATA ANALYZER")
print("=" * 50)


# 1. Total Revenue

total_revenue = df["Revenue"].sum()
print(f"\nTotal Revenue: ₹{total_revenue:,.2f}")


# 2. Top Selling Products

product_sales = df.groupby("Product")["Quantity"].sum().sort_values(ascending=False)

print("\nTop Selling Products")
print(product_sales)


# 3. Revenue by Product

revenue_by_product = df.groupby("Product")["Revenue"].sum()

print("\nRevenue by Product")
print(revenue_by_product)


# 4. Monthly Revenue Analysis

df["Month"] = df["Date"].dt.strftime("%B")

monthly_revenue = df.groupby("Month")["Revenue"].sum()

print("\nMonthly Revenue")
print(monthly_revenue)


# 5. Best Revenue Generating Product

best_product = revenue_by_product.idxmax()
best_revenue = revenue_by_product.max()

print(f"\nHighest Revenue Product: {best_product}")
print(f"Revenue Generated: ₹{best_revenue:,.2f}")


# 6. Category Analysis

category_revenue = df.groupby("Category")["Revenue"].sum()

print("\nRevenue by Category")
print(category_revenue)


 

# 8. Visualization 1
# Product Sales Bar Chart

plt.figure(figsize=(8,5))
product_sales.plot(kind="bar")
plt.title("Product Sales Quantity")
plt.xlabel("Product")
plt.ylabel("Units Sold")
plt.tight_layout()
plt.show()


# 9. Visualization 2
# Revenue Distribution Pie Chart

plt.figure(figsize=(7,7))
category_revenue.plot(
    kind="pie",
    autopct="%1.1f%%"
)
plt.title("Revenue Distribution by Category")
plt.ylabel("")
plt.show()


# 10. Visualization 3
# Monthly Revenue Trend

plt.figure(figsize=(8,5))
monthly_revenue.plot(
    kind="line",
    marker="o"
)
plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Revenue (₹)")
plt.grid(True)
plt.tight_layout()
plt.show()

print("\nAnalysis Completed Successfully!")