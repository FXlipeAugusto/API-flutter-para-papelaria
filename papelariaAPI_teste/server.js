// Servidor de TESTE local que imita o contrato da prova (não entregar).
const express = require('express');
const cors = require('cors');
const app = express();
app.use(cors());
app.use(express.json());

let materiais = [];
let proximoId = 1;

app.get('/materiais', (req, res) => res.json(materiais));
app.post('/materiais', (req, res) => {
  const { nome, marca, estoque } = req.body;
  const novo = { id: proximoId++, nome, marca, estoque };
  materiais.push(novo);
  res.status(201).json(novo);
});
app.put('/materiais/:id', (req, res) => {
  const m = materiais.find(x => String(x.id) === req.params.id);
  if (!m) return res.status(404).json({ erro: 'não encontrado' });
  const { nome, marca, estoque } = req.body;
  Object.assign(m, { nome, marca, estoque });
  res.json(m);
});
app.delete('/materiais/:id', (req, res) => {
  materiais = materiais.filter(x => String(x.id) !== req.params.id);
  res.status(204).end();
});
app.listen(3000, () => console.log('API de teste em http://localhost:3000/materiais'));
