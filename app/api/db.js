import pkg from 'pg';
const { Pool } = pkg;

const config = {
  host: process.env.DB_HOST,
  port: Number(process.env.DB_PORT || 5432),
  database: process.env.DB_NAME,
  user: process.env.DB_USER || process.env.DB_USERNAME,
  password: process.env.DB_PASSWORD,
  ssl: process.env.DB_SSL === 'true' ? { rejectUnauthorized: false } : false,
  max: Number(process.env.DB_POOL_SIZE || 10),
  idleTimeoutMillis: 30000,
};

export const pool = new Pool(config);

export async function ping() {
  const res = await pool.query('select 1 as ok');
  return res.rows[0].ok === 1;
}

export async function migrate() {
  const ddl = `
    create table if not exists notes(
      id serial primary key,
      title text not null,
      created_at timestamptz default now()
    );
  `;
  await pool.query(ddl);
}

export async function addNote(title) {
  const res = await pool.query('insert into notes(title) values($1) returning id, title, created_at', [title]);
  return res.rows[0];
}

export async function listNotes() {
  const res = await pool.query('select id, title, created_at from notes order by id desc limit 50');
  return res.rows;
}
