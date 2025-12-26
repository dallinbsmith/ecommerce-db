# E-Commerce Database Design & Query Practice

A comprehensive PostgreSQL database project focused on practicing database design, complex queries, and performance optimization.

## Overview

This project demonstrates:
- **Complex schema design** with multiple relationships
- **Query optimization** using indexes and constraints
- **Complex SQL queries** (joins, aggregations, subqueries, CTEs, window functions)
- **PostgreSQL-specific features** (full-text search, check constraints, GIN indexes)

##Database Schema

### Tables & Relationships

1. **Customers** - Primary customer information
2. **Categories** - Hierarchical product categorization (self-referential)
3. **Products** - Product catalog with pricing and inventory
4. **Orders** - Customer purchase records
5. **Order Items** - Line items within orders
6. **Reviews** - Product ratings and comments

## Setup

```bash
bundle install
rails db:create db:migrate db:seed
rails console  # Explore the data
```

##Practice Areas

- Complex JOINs and aggregations
- Index optimization
- Full-text search
- Hierarchical queries
- Query performance analysis

See the migration files and models for detailed schema design!
