
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import os

# Create Output Folder
os.makedirs("Output", exist_ok=True)

# ==================================
# STEP 1: LOAD CSV DATASET
# ==================================

df = pd.read_csv("Dataset/sales_data.csv")

print("FIRST 5 ROWS:")
print(df.head())

print("\nDATASET INFORMATION:")
df.info()

print("\nSTATISTICAL SUMMARY:")
print(df.describe())

print("\nDATASET SHAPE:")
print(df.shape)


# ==================================
# STEP 2: HANDLE MISSING VALUES
# ==================================

print("\nMISSING VALUES BEFORE CLEANING:")
print(df.isnull().sum())

df["Quantity"] = df["Quantity"].fillna(df["Quantity"].mean())
df["Revenue"] = df["Revenue"].fillna(df["Revenue"].mean())

print("\nMISSING VALUES AFTER CLEANING:")
print(df.isnull().sum())


# ==================================
# STEP 3: REMOVE DUPLICATES
# ==================================

print("\nDUPLICATES BEFORE REMOVING:")
print(df.duplicated().sum())

df = df.drop_duplicates()

print("\nDUPLICATES AFTER REMOVING:")
print(df.duplicated().sum())


# ==================================
# STEP 4: GROUP DATA BY CATEGORY
# ==================================

print("\nTOTAL REVENUE BY CATEGORY:")

category_revenue = df.groupby("Category")["Revenue"].sum()

print(category_revenue)

# Save Category Revenue
category_revenue.to_csv("Output/category_revenue.csv")


# ==================================
# STEP 5: SORT DATA
# ==================================

sorted_data = df.sort_values(
    by=["Category", "Revenue"],
    ascending=[True, False]
)

print("\nSORTED DATA:")
print(sorted_data)

# Save Sorted Data
sorted_data.to_csv("Output/sorted_data.csv", index=False)


# ==================================
# STEP 6: CORRELATION MATRIX
# ==================================

print("\nCORRELATION MATRIX:")

correlation_matrix = df.corr(numeric_only=True)

print(correlation_matrix)

# Save Correlation Matrix
correlation_matrix.to_csv("Output/correlation_matrix.csv")


# ==================================
# STEP 7: CREATE CORRELATION HEATMAP
# ==================================

plt.figure(figsize=(8, 6))

sns.heatmap(
    correlation_matrix,
    annot=True,
    cmap="coolwarm",
    fmt=".2f"
)

plt.title("Sales Data Correlation Heatmap")
plt.tight_layout()

# Save Heatmap
plt.savefig("Output/correlation_heatmap.png")

plt.show()


# ==================================
# STEP 8: SAVE CLEANED DATASET
# ==================================

df.to_csv("Output/cleaned_sales_data.csv", index=False)


# ==================================
# FINAL PROJECT OUTPUT
# ==================================

print("\nALL OUTPUT FILES GENERATED SUCCESSFULLY!")

print("\nGenerated Files:")

print("1. cleaned_sales_data.csv")
print("2. category_revenue.csv")
print("3. sorted_data.csv")
print("4. correlation_matrix.csv")
print("5. correlation_heatmap.png")
