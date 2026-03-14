import React from "react";

const menu = [
  { id: 1, name: "Pizza", price: 200 },
  { id: 2, name: "Burger", price: 120 },
  { id: 3, name: "Pasta", price: 150 },
  { id: 4, name: "Sandwich", price: 100 }
];

function MenuList({ addToCart }) {

  return (
    <table className="table">

      <thead>
        <tr>
          <th>ID</th>
          <th>Food Item</th>
          <th>Price</th>
          <th>Action</th>
        </tr>
      </thead>

      <tbody>

        {menu.map((item) => (

          <tr key={item.id}>

            <td>{item.id}</td>
            <td>{item.name}</td>
            <td>₹{item.price}</td>

            <td>
              <button onClick={() => addToCart(item)}>
                Add
              </button>
            </td>

          </tr>

        ))}

      </tbody>

    </table>
  );
}

export default MenuList;