const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify({ message: 'Cart Service Running' }));
});
server.listen(3004, () => console.log('Cart service on port 3004'));
