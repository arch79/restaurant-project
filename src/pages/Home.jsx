import React from "react";
import { Link } from "react-router-dom";

function Home() {

  return (
    <div className="home">

      <h2>Welcome to Food Ordering App 🍕</h2>

      <p>Order your favorite food easily!</p>

      <Link to="/menu">
        <button className="homeBtn">View Menu</button>
      </Link>

    </div>
  );
}

export default Home;