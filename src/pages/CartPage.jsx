import React from "react";
import { Link } from "react-router-dom";

import Cart from "../components/Cart";
import OrderForm from "../components/OrderForm";

function CartPage({ cart, setOrder }) {

  return (
    <div>

      <h2>Your Cart</h2>

      <Cart cart={cart} />

      <OrderForm cart={cart} setOrder={setOrder} />

      <Link to="/menu">
        <button>Back to Menu</button>
      </Link>

    </div>
  );
}

export default CartPage;