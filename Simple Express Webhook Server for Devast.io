/** @module WebHook */
const express = require ("express");

const __PORT__ = 8000;
const app = express ();

// Middleware to automatically parse JSON bodies
app.use (express.json ());

/**
 * POST /devast
 */
app.post ("/devast", function (req, res) {

  console.log (JSON.stringify (req.body));

  // Send back a simple confirmation
  res.json ({
    type: "commands",
    content: [
      "!item-all=shotgun",
      "!item-all=wood",
      "!item-all=workbench",
    ]
  });
});

// Fallback for other routes
app.use (function (req, res) {

  res.status(404).json ({ error: "Not found" });
});

// Start the server
app.listen(__PORT__);
