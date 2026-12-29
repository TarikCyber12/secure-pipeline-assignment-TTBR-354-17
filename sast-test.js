const express = require('express');
const app = express();
app.get('/test', (req, res) => {
  eval(req.query.code);
  res.send('<h1>' + req.query.name + '</h1>');
});
