# E-Commerce Frontend

Next.js 15 frontend with server-side rendering for the E-Commerce database project.

## Features

- **Server-Side Rendering**: Data fetched on the server for optimal performance
- **Modern UI**: Clean, responsive design with Tailwind CSS
- **Dashboard**: Overview with key statistics
- **Product Catalog**: Browse all products with ratings and stock status
- **Customer Management**: View customer information and spending metrics
- **Order Tracking**: Complete order history with status tracking

## Setup

```bash
# Install dependencies
npm install

# Run development server
npm run dev
```

Visit http://localhost:3000

## API Connection

The frontend connects to the Rails API at http://localhost:5000

Make sure the Rails server is running:
```bash
cd ../
rails server -p 5000
```

## Pages

- `/` - Dashboard with statistics
- `/products` - Product catalog
- `/customers` - Customer list
- `/orders` - Order history
