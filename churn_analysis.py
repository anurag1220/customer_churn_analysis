import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_excel('data/Telco_customer_churn.xlsx')

print('Dataset Shape:', df.shape)
print('\nColumns:')
print(df.columns.tolist())

print('\nChurn Distribution:')
print(df['Churn Label'].value_counts())

plt.figure(figsize=(6,4))
sns.countplot(x='Churn Label', data=df)
plt.title('Customer Churn Distribution')
plt.tight_layout()
plt.savefig('churn_distribution.png')

plt.figure(figsize=(8,4))
sns.countplot(x='Contract', hue='Churn Label', data=df)
plt.xticks(rotation=15)
plt.tight_layout()
plt.savefig('contract_vs_churn.png')

print('\nCharts saved successfully!')
