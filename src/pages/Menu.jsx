import React from "react";
import { Link } from "react-router-dom";
import MenuList from "../components/MenuList";

function Menu({ addToCart }) {

  return (
    <div>

      <h2>Menu</h2>

      <MenuList addToCart={addToCart} />

      <Link to="/cart">
        <button className="cartBtn">
          Go To Cart
        </button>
      </Link>

    </div>
  );
}

export default Menu;