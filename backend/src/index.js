const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const { Pool } = require('pg');
const jwt = require('jsonwebtoken');

const app = express();
const PORT = process.env.PORT || 4000;
const JWT_SECRET = process.env.JWT_SECRET || 'chatbot-secret-key-2026';

const pool = new Pool({
  connectionString: process.env.DATABASE_URL || 'postgres://chatbot:chatbot123@localhost:5432/chatbot'
});

app.use(helmet());
app.use(cors({
  origin: ['http://localhost:3000', 'http://127.0.0.1:3000'],
  credentials: true
}));
app.use(express.json());

const authenticateToken = (req, res, next) => {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];
  
  if (!token) {
    return res.status(401).json({ error: 'Token requerido' });
  }
  
  jwt.verify(token, JWT_SECRET, (err, decoded) => {
    if (err) {
      return res.status(403).json({ error: 'Token inválido' });
    }
    req.sessionId = decoded.sessionId;
    next();
  });
};

app.post('/api/auth/token', (req, res) => {
  const sessionId = req.body.sessionId || `session_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`;
  const token = jwt.sign({ sessionId }, JWT_SECRET, { expiresIn: '24h' });
  res.json({ token, sessionId });
});

const normalizeText = (text) => {
  return text
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9\s]/g, '')
    .trim();
};

const findBestMatch = async (userMessage) => {
  const normalizedInput = normalizeText(userMessage);
  const inputWords = normalizedInput.split(/\s+/);
  
  const result = await pool.query('SELECT * FROM questions');
  const questions = result.rows;
  
  let bestMatch = null;
  let highestScore = 0;
  
  for (const q of questions) {
    let score = 0;
    const keywords = q.keywords.map(k => normalizeText(k));
    
    for (const word of inputWords) {
      for (const keyword of keywords) {
        if (keyword.includes(word) || word.includes(keyword)) {
          score += 1;
        }
        if (keyword === word) {
          score += 2;
        }
      }
    }
    
    if (score > highestScore) {
      highestScore = score;
      bestMatch = q;
    }
  }
  
  return { match: bestMatch, score: highestScore };
};

app.post('/api/chat', authenticateToken, async (req, res) => {
  try {
    const { message } = req.body;
    const sessionId = req.sessionId;
    
    if (!message || message.trim() === '') {
      return res.status(400).json({ error: 'Mensaje vacío' });
    }
    
    const { match, score } = await findBestMatch(message);
    
    let response;
    let matchedQuestionId = null;
    
    if (match && score >= 1) {
      response = match.answer;
      matchedQuestionId = match.id;
    } else {
      response = 'Lo siento, no pude comprender tu consulta. ¿Podrías reformularla? Puedo ayudarte con información sobre horarios, contacto, ubicación, servicios, precios, métodos de pago, citas, garantías y más.';
    }
    
    await pool.query(
      'INSERT INTO conversations (session_id, user_message, bot_response, matched_question_id) VALUES ($1, $2, $3, $4)',
      [sessionId, message, response, matchedQuestionId]
    );
    
    res.json({ 
      response,
      understood: score >= 1
    });
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
});

app.get('/api/questions', authenticateToken, async (req, res) => {
  try {
    const result = await pool.query('SELECT id, question, keywords FROM questions ORDER BY id');
    res.json(result.rows);
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
});

app.post('/api/questions', authenticateToken, async (req, res) => {
  try {
    const { keywords, question, answer } = req.body;
    
    if (!keywords || !question || !answer) {
      return res.status(400).json({ error: 'Faltan campos requeridos' });
    }
    
    const result = await pool.query(
      'INSERT INTO questions (keywords, question, answer) VALUES ($1, $2, $3) RETURNING *',
      [keywords, question, answer]
    );
    
    res.status(201).json(result.rows[0]);
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
});

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', timestamp: new Date().toISOString() });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});

