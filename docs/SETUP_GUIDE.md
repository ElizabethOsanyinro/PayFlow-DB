# PayFlow Setup Guide

Step-by-step instructions for setting up PayFlow database.

## Prerequisites

- PostgreSQL 12+ installed
- Git installed
- This repository cloned

## Installation

### Step 1: Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/payflow-db.git
cd payflow-db
```

### Step 2: Download CSV Files

1. Go to: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
2. Download the dataset
3. Extract CSV files
4. Note the path (e.g., ~/Downloads/brazilian-ecommerce/)

### Step 3: Create Database

```bash
psql -U postgres -h localhost -c "CREATE DATABASE payflow_dev;"
```

### Step 4: Create Raw Tables

Edit sql/02_load_raw_data.sql and update file paths:

Change:
```sql
COPY raw_customers FROM '/path/to/olist_customers_dataset.csv'
```

To your actual path:
```sql
COPY raw_customers FROM '/home/user/Downloads/brazilian-ecommerce/olist_customers_dataset.csv'
```

Then run:
```bash
psql -U postgres -d payflow_dev -f sql/01_create_raw_tables.sql
```

### Step 5: Load Raw Data

```bash
psql -U postgres -d payflow_dev -f sql/02_load_raw_data.sql
```

Expected output should show row counts for all 5 raw tables.

### Step 6: Create Final Tables

```bash
psql -U postgres -d payflow_dev -f sql/03_create_final_tables.sql
```

### Step 7: Transform Data

Run each transformation in order:

```bash
psql -U postgres -d payflow_dev -f sql/04_load_customers.sql
psql -U postgres -d payflow_dev -f sql/05_load_merchants.sql
psql -U postgres -d payflow_dev -f sql/06_load_transactions.sql
```

### Step 8: Verify

```bash
psql -U postgres -d payflow_dev -f sql/07_verify_data.sql
```

## Troubleshooting

### CSV files not found
Check that paths in sql/02_load_raw_data.sql match your system.

### Connection refused
PostgreSQL not running. Start the service.

### Permission denied
Make sure CSV files are readable.

## Next Steps

Run analytics queries from README.md

## Support

See README.md for more information.