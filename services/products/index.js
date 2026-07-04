const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify({ message: 'Products Service Running' }));
});
server.listen(3002, () => console.log('Products service on port 3002'));
