import React from "react";

function Cart({ cart }) {

  const total = cart.reduce((sum, item) => sum + item.price, 0);

  return (
    <div>

      <table className="table">

        <thead>
          <tr>
            <th>Food</th>
            <th>Price</th>
          </tr>
        </thead>

        <tbody>

          {cart.map((item, index) => (
            <tr key={index}>
              <td>{item.name}</td>
              <td>₹{item.price}</td>
            </tr>
          ))}

        </tbody>

      </table>

      <h3>Total: ₹{total}</h3>

    </div>
  );
}

export default Cart;