const express = require('express');
const app = express();

app.get('/run', (req, res) => {
  const result = eval(req.query.code);
  res.send('<h1>' + req.query.name + '</h1>' + result);
});

app.listen(3000);
