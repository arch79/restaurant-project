import React, { useState } from "react";
import { useNavigate } from "react-router-dom";

function OrderForm({ cart, setOrder }) {

  const navigate = useNavigate();

  const [name, setName] = useState("");
  const [address, setAddress] = useState("");

  const placeOrder = () => {

    const orderData = {
      name,
      address,
      items: cart
    };

    setOrder(orderData);

    navigate("/confirmation");
  };

  return (
    <div>

      <h3>Customer Details</h3>

      <input
        type="text"
        placeholder="Name"
        onChange={(e) => setName(e.target.value)}
      />

      <input
        type="text"
        placeholder="Address"
        onChange={(e) => setAddress(e.target.value)}
      />

      <button onClick={placeOrder}>
        Place Order
      </button>

    </div>
  );
}

export default OrderForm;