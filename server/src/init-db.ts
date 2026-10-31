import dotenv from 'dotenv'
import { Client, Pool } from 'pg'
import { ensureProductsTable } from './db.js'

dotenv.config()

const host = process.env.DB_HOST || 'localhost'
const user = process.env.DB_USER || 'postgres'
const password = process.env.DB_PASSWORD || ''
const port = Number.parseInt(process.env.DB_PORT || '5432', 10)
const database = process.env.DB_NAME || 'ashlar_db'

async function createDatabase(): Promise<void> {
  const client = new Client({
    host,
    user,
    password,
    port,
    database: 'postgres'
  })

  await client.connect()
  try {
    const result = await client.query(
      'SELECT 1 FROM pg_database WHERE datname = $1',
      [database]
    )

    if (result.rows.length === 0) {
      const quotedDatabase = `"${database.replace(/"/g, '""')}"`
      await client.query(`CREATE DATABASE ${quotedDatabase}`)
    }

    console.log(`Database created or already exists: ${database}`)
  } finally {
    await client.end()
  }
}

async function createTables(): Promise<void> {
  const pool = new Pool({
    host,
    user,
    password,
    database,
    port,
    max: 5
  })

  try {
    const connection = await pool.connect()
    try {
      await ensureProductsTable(connection)
    } finally {
      connection.release()
    }

    console.log('Table created or already exists: products')
  } finally {
    await pool.end()
  }
}

async function run(): Promise<void> {
  try {
    await createDatabase()
    await createTables()
    console.log('Database initialization complete.')
  } catch (error) {
    console.error('Database initialization failed:', error)
    process.exitCode = 1
  }
}

void run()
