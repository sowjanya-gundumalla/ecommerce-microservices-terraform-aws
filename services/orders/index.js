const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify({ message: 'Orders Service Running' }));
});
server.listen(3003, () => console.log('Orders service on port 3003'));
