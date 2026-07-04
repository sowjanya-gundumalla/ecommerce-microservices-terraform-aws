const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify({ message: 'User Service Running' }));
});
server.listen(3001, () => console.log('User service on port 3001'));
