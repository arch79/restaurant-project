import React from "react";
import { Link } from "react-router-dom";

function Confirmation({ order }) {

  if (!order) {
    return (
      <div>
        <h2>No Order Found</h2>
        <Link to="/">
          <button>Go Home</button>
        </Link>
      </div>
    );
  }

  return (
    <div>

      <h2>✅ Order Confirmed</h2>

      <p>Name: {order.name}</p>
      <p>Address: {order.address}</p>

      <h3>Items Ordered</h3>

      <ul>
        {order.items.map((item, index) => (
          <li key={index}>
            {item.name} - ₹{item.price}
          </li>
        ))}
      </ul>

    </div>
  );
}

export default Confirmation;