You want the project structured with **`components` and `pages` folders**, and include **MenuList, CartPage, and OrderForm**. Below is a **clean working structure and full code**.

---

# 📁 Project Structure

```
project
│
├── index.html
├── package.json
│
└── src
    │
    ├── main.jsx
    ├── App.jsx
    ├── App.css
    │
    ├── components
    │      ├── MenuList.jsx
    │      └── OrderForm.jsx
    │
    └── pages
           └── CartPage.jsx
```

---

# 1️⃣ `src/main.jsx`

```javascript
import React from "react";
import ReactDOM from "react-dom/client";
import App from "./App";
import "./App.css";

ReactDOM.createRoot(document.getElementById("root")).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
```

---

# 2️⃣ `src/App.jsx`

```javascript
import React, { useState } from "react";
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";

import MenuList from "./components/MenuList";
import CartPage from "./pages/CartPage";

function App() {
  const [cart, setCart] = useState([]);

  const addToCart = (item) => {
    setCart((prev) => [...prev, item]);
  };

  return (
    <Router>
      <div className="container">
        <h1>🍔 Food Ordering App</h1>

        <Routes>
          <Route path="/" element={<MenuList addToCart={addToCart} />} />

          <Route path="/cart" element={<CartPage cart={cart} />} />
        </Routes>
      </div>
    </Router>
  );
}

export default App;
```

---

# 3️⃣ `src/components/MenuList.jsx`

```javascript
import React from "react";
import { Link } from "react-router-dom";

const menu = [
  { id: 1, name: "Pizza", price: 200 },
  { id: 2, name: "Burger", price: 120 },
  { id: 3, name: "Pasta", price: 150 },
  { id: 4, name: "Sandwich", price: 100 }
];

function MenuList({ addToCart }) {
  return (
    <div>

      <h2>Menu</h2>

      {menu.map((item) => (
        <div className="card" key={item.id}>
          <h3>{item.name}</h3>
          <p>₹{item.price}</p>

          <button onClick={() => addToCart(item)}>
            Add to Cart
          </button>
        </div>
      ))}

      <Link to="/cart">
        <button className="cartBtn">Go To Cart</button>
      </Link>

    </div>
  );
}

export default MenuList;
```

---

# 4️⃣ `src/pages/CartPage.jsx`

```javascript
import React from "react";
import { Link } from "react-router-dom";
import OrderForm from "../components/OrderForm";

function CartPage({ cart }) {

  const total = cart.reduce((sum, item) => sum + item.price, 0);

  return (
    <div>

      <h2>Your Cart</h2>

      {cart.length === 0 ? (
        <p>No items in cart</p>
      ) : (
        <ul>
          {cart.map((item, index) => (
            <li key={index}>
              {item.name} - ₹{item.price}
            </li>
          ))}
        </ul>
      )}

      <h3>Total: ₹{total}</h3>

      <OrderForm cart={cart} />

      <Link to="/">
        <button>Back to Menu</button>
      </Link>

    </div>
  );
}

export default CartPage;
```

---

# 5️⃣ `src/components/OrderForm.jsx`

```javascript
import React, { useState } from "react";

function OrderForm({ cart }) {

  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [address, setAddress] = useState("");

  const handleOrder = () => {

    const order = {
      customer: { name, email, address },
      items: cart
    };

    console.log("Order placed:", order);

    alert(`Order Confirmed!
Name: ${name}
Email: ${email}
Address: ${address}`);
  };

  return (
    <div>

      <h2>Customer Details</h2>

      <input
        type="text"
        placeholder="Name"
        onChange={(e) => setName(e.target.value)}
      />

      <input
        type="email"
        placeholder="Email"
        onChange={(e) => setEmail(e.target.value)}
      />

      <input
        type="text"
        placeholder="Address"
        onChange={(e) => setAddress(e.target.value)}
      />

      <br />

      <button onClick={handleOrder}>
        Place Order
      </button>

    </div>
  );
}

export default OrderForm;
```

---

# 6️⃣ `src/App.css`

```css
body{
font-family:Arial;
background:#f5f5f5;
text-align:center;
}

.container{
width:600px;
margin:auto;
}

.card{
background:white;
padding:15px;
margin:10px;
border-radius:8px;
box-shadow:0 0 5px rgba(0,0,0,0.2);
}

button{
padding:8px 12px;
margin-top:5px;
background:#ff6b6b;
color:white;
border:none;
border-radius:5px;
cursor:pointer;
}

input{
display:block;
margin:10px auto;
padding:8px;
width:200px;
}

.cartBtn{
background:#4CAF50;
}
```

---

# ✅ Now Your Project Has

✔ **components**

* MenuList
* OrderForm

✔ **pages**

* CartPage

✔ **React Router navigation**

✔ **Cart + Order Form**

---

💡 If you want, I can also show you a **much cleaner professional structure used in real React projects** (with `context`, `hooks`, `assets`, etc.).
