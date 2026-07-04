const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/html' });
  res.end(`
    <html>
      <body style="font-family:sans-serif; text-align:center; padding:50px">
        <h1>E-Commerce Frontend is Live!</h1>
        <p>Backend Services:</p>
        <ul style="list-style:none">
          <li>✅ User Service - Port 3001</li>
          <li>✅ Products Service - Port 3002</li>
          <li>✅ Orders Service - Port 3003</li>
          <li>✅ Cart Service - Port 3004</li>
        </ul>
      </body>
    </html>
  `);
});
server.listen(3000, () => console.log('Frontend on port 3000'));
