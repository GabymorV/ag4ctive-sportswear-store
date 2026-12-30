import { BrowserRouter, NavLink, Route, Routes } from 'react-router'
import Catalog from './pages/Catalog'
import Home from './pages/Home'
import Product from './pages/Product'

function App() {
  return (
    <BrowserRouter>
      <nav className="flex gap-6 p-4 bg-pink-700 text-white font-semibold">
        <NavLink to="/">Home</NavLink>
        <NavLink to="/catalog">Catalog</NavLink>
        <NavLink to="/product/demo">Product</NavLink>
      </nav>
      <main className="min-h-screen p-8 bg-pink-50">
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/catalog" element={<Catalog />} />
          <Route path="/product/:id" element={<Product />} />
        </Routes>
      </main>
    </BrowserRouter>
  )
}

export default App