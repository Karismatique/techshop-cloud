const express = require('express');
const redis = require('redis');
const { ServiceBusClient } = require('@azure/service-bus');
const sql = require('mssql');
const dotenv = require('dotenv');

dotenv.config();

const app = express();
app.use(express.json());

// Configuration Redis
const redisClient = redis.createClient({
  url: process.env.REDIS_URL || 'redis://redis-service:6379'
});
redisClient.connect().catch(console.error);

// Configuration Service Bus
const serviceBusClient = new ServiceBusClient(process.env.SERVICE_BUS_CONNECTION_STRING || '');
const sender = serviceBusClient.createSender('commandes');

// Configuration SQL
const sqlConfig = {
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  server: process.env.DB_HOST,
  database: process.env.DB_NAME,
  options: {
    encrypt: true,
    trustServerCertificate: false
  }
};

// Health check
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'healthy' });
});

// Test Redis
app.get('/test-redis', async (req, res) => {
  try {
    await redisClient.set('test', 'OK');
    const value = await redisClient.get('test');
    res.json({ redis: 'connected', test: value });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// CREATE COMMANDE - envoie un message dans Service Bus
app.post('/commandes', async (req, res) => {
  try {
    const { client_id, montant } = req.body;
    
    if (!client_id || !montant) {
      return res.status(400).json({ error: 'client_id et montant requis' });
    }

    const message = {
      client_id,
      montant,
      timestamp: new Date().toISOString(),
      statut: 'traite'
    };

    // Envoyer au Service Bus
    await sender.sendMessages({ body: message });
    
    res.status(202).json({ 
      message: 'Commande reçue, en cours de traitement',
      data: message
    });
  } catch (error) {
    console.error('Erreur:', error);
    res.status(500).json({ error: error.message });
  }
});

// Health endpoint pour les probes Kubernetes
app.get('/ready', (req, res) => res.status(200).send('OK'));
app.get('/live', (req, res) => res.status(200).send('OK'));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`API démarrée sur le port ${PORT}`);
});