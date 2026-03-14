import React, { useState } from "react";
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";

import Home from "./pages/Home";
import Menu from "./pages/Menu";
import CartPage from "./pages/CartPage";
import Confirmation from "./pages/Confirmation";

function App() {

  const [cart, setCart] = useState([]);
  const [order, setOrder] = useState(null);

  const addToCart = (item) => {
    setCart([...cart, item]);
  };

  return (
    <Router>

      <div className="container">

        <h1>🍔 Food Ordering App</h1>

        <Routes>

          <Route path="/" element={<Home />} />

          <Route
            path="/menu"
            element={<Menu addToCart={addToCart} />}
          />

          <Route
            path="/cart"
            element={
              <CartPage cart={cart} setOrder={setOrder} />
            }
          />

          <Route
            path="/confirmation"
            element={<Confirmation order={order} />}
          />

        </Routes>

      </div>

    </Router>
  );
}

export default App;