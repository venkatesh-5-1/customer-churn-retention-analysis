"""
Customer Churn & Retention Analytics — Exploratory Data Analysis
Author: Poojari Venkatesh
Description: Reads Customer_Data from Excel, prints key churn KPIs,
             and exports publication-ready retention charts.
"""

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

sns.set_theme(style="whitegrid")
FILE_PATH = "Customer_Churn_Retention_Dashboard.xlsx"
df = pd.read_excel(FILE_PATH, sheet_name="Customer_Data")

print(f"Dataset Shape: {df.shape[0]:,} rows x {df.shape[1]} columns")
print(f"Overall Churn Rate: {df['Churn_Flag'].mean()*100:.1f}%")
print(f"Monthly Revenue at Risk: ${df.loc[df['Churn_Flag']==1, 'Monthly_Charges'].sum():,.2f}")

# 1. Churn Rate by Contract Type
plt.figure(figsize=(7.5, 4.5))
c_order = ['Month-to-Month', 'One Year', 'Two Year']
c_rates = df.groupby('Contract_Type')['Churn_Flag'].mean().reindex(c_order) * 100
sns.barplot(x=c_rates.index, y=c_rates.values, color="#DC2626")
plt.title("Customer Churn Rate by Contract Type (%)", fontsize=13, fontweight="bold")
plt.ylabel("Churn Rate (%)")
plt.tight_layout()
plt.savefig("churn_by_contract.png", dpi=150)
plt.close()

# 2. Churn Heatmap: Contract Type x Tenure Band
t_order = ['0–12 Mo', '13–24 Mo', '25–48 Mo', '49–72 Mo']
pivot = df.pivot_table(values='Churn_Flag', index='Contract_Type', columns='Tenure_Band', aggfunc='mean').reindex(index=c_order, columns=t_order) * 100
plt.figure(figsize=(8, 4.2))
sns.heatmap(pivot, annot=True, fmt=".1f", cmap="YlOrRd", linewidths=0.5)
plt.title("Churn Rate Heatmap (%) — Contract Type × Tenure Cohort", fontsize=12, fontweight="bold")
plt.tight_layout()
plt.savefig("churn_cohort_heatmap.png", dpi=150)
plt.close()

print("Saved charts: churn_by_contract.png, churn_cohort_heatmap.png")
