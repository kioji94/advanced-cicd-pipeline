'use strict';

const test = require('node:test');
const assert = require('node:assert');
const http = require('http');
const { handler } = require('./server');

function request(path) {
  return new Promise((resolve, reject) => {
    const server = http.createServer(handler);
    server.listen(0, () => {
      const port = server.address().port;
      http.get({ host: '127.0.0.1', port, path }, (res) => {
        let body = '';
        res.on('data', (chunk) => { body += chunk; });
        res.on('end', () => {
          server.close();
          resolve({ status: res.statusCode, body });
        });
      }).on('error', reject);
    });
  });
}

test('GET / returns the greeting', async () => {
  const res = await request('/');
  assert.strictEqual(res.status, 200);
  assert.match(res.body, /Advanced CI\/CD Pipeline/);
});

test('GET /health returns ok JSON', async () => {
  const res = await request('/health');
  assert.strictEqual(res.status, 200);
  assert.deepStrictEqual(JSON.parse(res.body), { status: 'ok' });
});

test('GET /missing returns 404', async () => {
  const res = await request('/missing');
  assert.strictEqual(res.status, 404);
});
