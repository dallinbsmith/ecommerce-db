import Link from 'next/link';

async function getStats() {
  const [products, customers, orders] = await Promise.all([
    fetch('http://localhost:5000/api/products', { cache: 'no-store' }).then(r => {
      if (!r.ok) throw new Error('Failed to fetch products');
      return r.json();
    }),
    fetch('http://localhost:5000/api/customers', { cache: 'no-store' }).then(r => {
      if (!r.ok) throw new Error('Failed to fetch customers');
      return r.json();
    }),
    fetch('http://localhost:5000/api/orders', { cache: 'no-store' }).then(r => {
      if (!r.ok) throw new Error('Failed to fetch orders');
      return r.json();
    }),
  ]);

  // Ensure arrays before processing
  const productsArray = Array.isArray(products) ? products : [];
  const customersArray = Array.isArray(customers) ? customers : [];
  const ordersArray = Array.isArray(orders) ? orders : [];

  return {
    productCount: productsArray.length,
    customerCount: customersArray.length,
    orderCount: ordersArray.length,
    totalRevenue: ordersArray.reduce((sum: number, order: any) => sum + parseFloat(order.total_amount), 0),
  };
}

export default async function Home() {
  const stats = await getStats();

  return (
    <div>
      <h1 className="text-4xl font-bold mb-8">E-Commerce Database Dashboard</h1>
      
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-12">
        <StatCard 
          title="Products" 
          value={stats.productCount} 
          link="/products"
          color="bg-blue-500"
        />
        <StatCard 
          title="Customers" 
          value={stats.customerCount} 
          link="/customers"
          color="bg-green-500"
        />
        <StatCard 
          title="Orders" 
          value={stats.orderCount} 
          link="/orders"
          color="bg-purple-500"
        />
        <StatCard 
          title="Total Revenue" 
          value={`$${stats.totalRevenue.toFixed(2)}`} 
          link="/orders"
          color="bg-orange-500"
        />
      </div>

      <div className="bg-white rounded-lg shadow-md p-6">
        <h2 className="text-2xl font-bold mb-4">About This Project</h2>
        <p className="text-gray-700 mb-4">
          This is a database design and query practice project featuring:
        </p>
        <ul className="list-disc list-inside space-y-2 text-gray-700">
          <li>Complex schema with 6 interconnected tables</li>
          <li>Optimized indexes for query performance</li>
          <li>PostgreSQL full-text search</li>
          <li>Hierarchical category structure</li>
          <li>Server-side rendering with Next.js 15</li>
          <li>RESTful API with Rails</li>
        </ul>
      </div>
    </div>
  );
}

function StatCard({ title, value, link, color }: { title: string; value: string | number; link: string; color: string }) {
  return (
    <Link href={link}>
      <div className={`${color} text-white rounded-lg shadow-lg p-6 hover:opacity-90 transition-opacity`}>
        <h3 className="text-lg font-semibold mb-2">{title}</h3>
        <p className="text-3xl font-bold">{value}</p>
      </div>
    </Link>
  );
}
