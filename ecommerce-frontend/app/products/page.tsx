async function getProducts() {
  const res = await fetch('http://localhost:5000/api/products', {
    cache: 'no-store'
  });
  if (!res.ok) throw new Error('Failed to fetch products');
  return res.json();
}

export default async function ProductsPage() {
  const products = await getProducts();

  return (
    <div>
      <h1 className="text-3xl font-bold mb-6">Products</h1>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {products.map((product: any) => (
          <div key={product.id} className="bg-white rounded-lg shadow-md p-6 hover:shadow-lg transition-shadow">
            <div className="flex justify-between items-start mb-3">
              <h2 className="text-xl font-bold text-gray-800">{product.name}</h2>
              <span className={`px-2 py-1 rounded text-sm font-semibold ${
                product.in_stock ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'
              }`}>
                {product.in_stock ? 'In Stock' : 'Out of Stock'}
              </span>
            </div>

            <p className="text-sm text-gray-600 mb-2">{product.category.full_path}</p>
            <p className="text-gray-700 mb-4 line-clamp-2">{product.description}</p>

            <div className="flex justify-between items-center mb-3">
              <span className="text-2xl font-bold text-blue-600">${product.price}</span>
              <span className="text-sm text-gray-600">Stock: {product.stock_quantity}</span>
            </div>

            <div className="flex items-center justify-between pt-3 border-t">
              <div className="flex items-center">
                <span className="text-yellow-500 mr-1">★</span>
                <span className="text-sm font-semibold">{product.average_rating || 'N/A'}</span>
                <span className="text-xs text-gray-500 ml-1">({product.review_count} reviews)</span>
              </div>
              <span className="text-xs text-gray-500">SKU: {product.sku}</span>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
