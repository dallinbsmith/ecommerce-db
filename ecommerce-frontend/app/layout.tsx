import type { Metadata } from "next";
import "./globals.css";
import Link from "next/link";

export const metadata: Metadata = {
  title: "E-Commerce Dashboard",
  description: "Database practice project",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body>
        <nav className="bg-blue-600 text-white shadow-lg">
          <div className="container mx-auto px-4 py-4">
            <div className="flex items-center justify-between">
              <Link href="/" className="text-2xl font-bold">E-Commerce DB</Link>
              <div className="flex gap-6">
                <Link href="/products" className="hover:text-blue-200">Products</Link>
                <Link href="/customers" className="hover:text-blue-200">Customers</Link>
                <Link href="/orders" className="hover:text-blue-200">Orders</Link>
              </div>
            </div>
          </div>
        </nav>
        <main className="container mx-auto px-4 py-8">
          {children}
        </main>
      </body>
    </html>
  );
}
