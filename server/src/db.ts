import { Pool, type PoolClient } from 'pg'
import dotenv from 'dotenv'

dotenv.config()

const databaseConfig = {
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'postgres',
  password: process.env.DB_PASSWORD || 'password',
  database: process.env.DB_NAME || 'ashlar_db',
  port: Number.parseInt(process.env.DB_PORT || '5432', 10)
}

const pool = new Pool({
  ...databaseConfig,
  max: 10
})

export async function getConnection(): Promise<PoolClient> {
  return pool.connect()
}

export async function ensureProductsTable(connection: PoolClient): Promise<void> {
  await connection.query(`
    CREATE TABLE IF NOT EXISTS products (
      id SERIAL PRIMARY KEY,
      name VARCHAR(255) NOT NULL,
      description TEXT NOT NULL,
      "teamName" VARCHAR(255) NOT NULL,
      "createdAt" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
      "updatedAt" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    )
  `)

  await connection.query(`
    CREATE OR REPLACE FUNCTION ashlar_set_updated_at()
    RETURNS TRIGGER AS $$
    BEGIN
      NEW."updatedAt" = CURRENT_TIMESTAMP;
      RETURN NEW;
    END;
    $$ LANGUAGE plpgsql
  `)

  await connection.query(`
    DO $$
    BEGIN
      IF NOT EXISTS (
        SELECT 1
        FROM pg_trigger
        WHERE tgname = 'products_set_updated_at'
          AND tgrelid = 'products'::regclass
          AND NOT tgisinternal
      ) THEN
        CREATE TRIGGER products_set_updated_at
        BEFORE UPDATE ON products
        FOR EACH ROW
        EXECUTE FUNCTION ashlar_set_updated_at();
      END IF;
    END;
    $$
  `)
}

export default pool
