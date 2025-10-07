// server.js
require('dotenv').config();
const express = require('express');
const cors = require('cors');
const mysql = require('mysql2/promise');
const path = require('path');

const app = express();
app.use(cors());
app.use(express.json({ limit: '20mb' })); // allow large payloads from Excel import

// Static serve frontend if you put index.html into ./public
app.use(express.static(path.join(__dirname, 'public')));

// Create MySQL pool
const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASS || '',
  database: process.env.DB_NAME || 'itam',
  waitForConnections: true,
  connectionLimit: 10,
  timezone: '+00:00'
});

// Health
app.get('/api/health', (req, res) => res.json({ ok: true, time: new Date() }));

/**
 * Devices
 */
// List devices
app.get('/api/devices', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM devices ORDER BY created_at DESC');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  }
});

// Get device
app.get('/api/devices/:id', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM devices WHERE id = ?', [req.params.id]);
    res.json(rows[0] || null);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  }
});

// Create device
app.post('/api/devices', async (req, res) => {
  try {
    const d = req.body;
    // accept id from client or generate
    const id = d.id || (`DEV${String(Date.now()).slice(-8)}`);
    const query = `INSERT INTO devices
      (id, category, name, type, serial, asset_code, issue_date, \`user\`, department, source, supplier, manufacturer, warranty_period, warranty_type, \`status\`, is_online, hostname, mac_address, qr_code_value, notes)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`;
    const params = [
      id,
      d.category || 'it',
      d.name || '',
      d.type || '',
      d.serial || '',
      d.assetCode || d.asset_code || '',
      d.issueDate ? new Date(d.issueDate) : (d.issue_date ? new Date(d.issue_date) : null),
      d.user || '',
      d.department || '',
      d.source || '',
      d.supplier || '',
      d.manufacturer || '',
      d.warrantyPeriod || d.warranty_period || '',
      d.warrantyType || d.warranty_type || '',
      d.status || 'Đang sử dụng',
      d.isOnline ? 1 : 0,
      d.hostname || '',
      d.macAddress || d.mac_address || '',
      d.qrCodeValue || d.qr_code_value || '',
      d.notes || ''
    ];
    await pool.query(query, params);
    const [rows] = await pool.query('SELECT * FROM devices WHERE id = ?', [id]);
    res.status(201).json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  }
});

// Bulk insert devices (accepts array)
app.post('/api/devices/bulk', async (req, res) => {
  const devices = req.body.devices || req.body || [];
  if (!Array.isArray(devices)) return res.status(400).json({ error: 'devices must be array' });
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const insertSQL = `INSERT INTO devices
      (id, category, name, type, serial, asset_code, issue_date, \`user\`, department, source, supplier, manufacturer, warranty_period, warranty_type, \`status\`, is_online, hostname, mac_address, qr_code_value, notes)
      VALUES ?`;
    const values = devices.map((d, idx) => {
      const id = d.id || `DEV${String(Date.now()).slice(-8)}${idx}`;
      return [
        id,
        d.category || 'it',
        d.name || '',
        d.type || '',
        d.serial || '',
        d.assetCode || d.asset_code || '',
        d.issueDate ? new Date(d.issueDate) : null,
        d.user || '',
        d.department || '',
        d.source || '',
        d.supplier || '',
        d.manufacturer || '',
        d.warrantyPeriod || d.warranty_period || '',
        d.warrantyType || d.warranty_type || '',
        d.status || 'Đang sử dụng',
        d.isOnline ? 1 : 0,
        d.hostname || '',
        d.macAddress || d.mac_address || '',
        d.qrCodeValue || d.qr_code_value || '',
        d.notes || ''
      ];
    });
    if (values.length) {
      await conn.query(insertSQL, [values]);
    }
    await conn.commit();
    res.json({ ok: true, inserted: values.length });
  } catch (err) {
    await conn.rollback();
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  } finally {
    conn.release();
  }
});

// Update device
app.put('/api/devices/:id', async (req, res) => {
  try {
    const d = req.body;
    const id = req.params.id;
    const q = `UPDATE devices SET
      category=?, name=?, type=?, serial=?, asset_code=?, issue_date=?, \`user\`=?, department=?, source=?, supplier=?, manufacturer=?, warranty_period=?, warranty_type=?, \`status\`=?, is_online=?, hostname=?, mac_address=?, qr_code_value=?, notes=?
      WHERE id=?`;
    const params = [
      d.category || 'it',
      d.name || '',
      d.type || '',
      d.serial || '',
      d.assetCode || d.asset_code || '',
      d.issueDate ? new Date(d.issueDate) : null,
      d.user || '',
      d.department || '',
      d.source || '',
      d.supplier || '',
      d.manufacturer || '',
      d.warrantyPeriod || d.warranty_period || '',
      d.warrantyType || d.warranty_type || '',
      d.status || 'Đang sử dụng',
      d.isOnline ? 1 : 0,
      d.hostname || '',
      d.macAddress || d.mac_address || '',
      d.qrCodeValue || d.qr_code_value || '',
      d.notes || '',
      id
    ];
    await pool.query(q, params);
    const [rows] = await pool.query('SELECT * FROM devices WHERE id = ?', [id]);
    res.json(rows[0] || null);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  }
});

// Delete device
app.delete('/api/devices/:id', async (req, res) => {
  try {
    const id = req.params.id;
    await pool.query('DELETE FROM devices WHERE id = ?', [id]);
    res.json({ ok: true });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  }
});

/**
 * Incidents
 */
app.get('/api/incidents', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM incidents ORDER BY report_date DESC');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  }
});

app.post('/api/incidents', async (req, res) => {
  try {
    const d = req.body;
    const id = d.id || (`INC${String(Date.now()).slice(-8)}`);
    const q = `INSERT INTO incidents 
    (id, device_id, device_name, report_date, description, resolved) VALUES (?, ?, ?, ?, ?, ?)`;
    await pool.query(q, [id, d.deviceId || d.device_id || null, d.deviceName || d.device_name || '', d.reportDate || new Date(), d.description || '', d.resolved ? 1 : 0]);
    const [rows] = await pool.query('SELECT * FROM incidents WHERE id = ?', [id]);
    res.status(201).json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'DB error' });
  }
});

// fallback to serve frontend
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

const port = process.env.PORT || 4000;
app.listen(port, () => {
  console.log(`Server listening on ${port}`);
});
