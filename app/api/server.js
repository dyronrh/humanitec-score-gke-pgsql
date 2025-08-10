import express from 'express';
import { pool, ping, migrate, addNote, listNotes } from './db.js';

const app = express();
app.use(express.json());

const PORT = Number(process.env.PORT || 8080);

app.get('/health', (req, res) => {
  res.json({ ok: true, service: 'humanitec-score-api', env: process.env.NODE_ENV || 'dev' });
});

app.get('/db-ping', async (req, res) => {
  try {
    const ok = await ping();
    res.json({ db: ok ? 'ok' : 'fail' });
  } catch (e) {
    res.status(500).json({ db: 'fail', error: String(e) });
  }
});

app.post('/migrate', async (req, res) => {
  try {
    await migrate();
    res.json({ migrated: true });
  } catch (e) {
    res.status(500).json({ migrated: false, error: String(e) });
  }
});

app.post('/notes', async (req, res) => {
  try {
    const title = (req.body && req.body.title) || 'hello';
    const row = await addNote(title);
    res.status(201).json(row);
  } catch (e) {
    res.status(500).json({ error: String(e) });
  }
});

app.get('/notes', async (req, res) => {
  try {
    const rows = await listNotes();
    res.json(rows);
  } catch (e) {
    res.status(500).json({ error: String(e) });
  }
});

app.listen(PORT, () => console.log(`API listening on :${PORT}`));

process.on('SIGTERM', () => { pool.end().then(() => process.exit(0)); });
