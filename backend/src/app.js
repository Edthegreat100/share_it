// Configuração da aplicação Express (sem arrancar o servidor).
const express = require('express');
const path = require('path');
const cors = require('cors');
const routes = require('./routes');
const { errorHandler } = require('./middleware/errors');

const app = express();

app.use(cors());
// As fotografias chegam em base64: o limite tem de ser maior do que o normal.
app.use(express.json({ limit: '8mb' }));
app.use('/uploads', express.static(path.join(__dirname, '..', 'uploads')));
app.use('/api', routes);
app.use(errorHandler);

module.exports = app;
