const express = require("express");
const axios = require("axios");

const app = express();
app.use(express.json());

// 🔐 Variáveis seguras (virão do Render)
const CLIENT_ID = process.env.ML_CLIENT_ID;
const CLIENT_SECRET = process.env.ML_CLIENT_SECRET;

// 🔥 ROTA PRA PEGAR TOKEN
app.get("/token", async (req, res) => {
  try {
    const response = await axios.post("https://api.mercadolibre.com/oauth/token", {
      grant_type: "client_credentials",
      client_id: CLIENT_ID,
      client_secret: CLIENT_SECRET
    });

    res.json({
      sistema: "Valory",
      token: response.data
    });

  } catch (err) {
    res.status(500).json({ erro: err.message });
  }
});

// TESTE
app.get("/", (req, res) => {
  res.send("Valory rodando 🚀");
});

app.listen(3000, () => {
  console.log("Servidor rodando na porta 3000");
});
{
  "name": "valory",
  "version": "1.0.0",
  "main": "server.js",
  "scripts": {
    "start": "node server.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "axios": "^1.6.0"
  }
}
