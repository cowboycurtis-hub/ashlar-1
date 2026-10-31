import express, { Request, Response } from 'express'
import cors from 'cors'
import bodyParser from 'body-parser'
import dotenv from 'dotenv'
import { ensureProductsTable, getConnection } from './db.js'
import type { PoolClient } from 'pg'

dotenv.config()

const app = express()
const PORT = process.env.PORT || 3000

// Middleware
app.use(cors())
app.use(bodyParser.json())

// Health check endpoint
app.get('/api/health', (req: Request, res: Response) => {
  res.json({ status: 'Server is running', timestamp: new Date() })
})

// API endpoints
app.get('/api/data', async (req: Request, res: Response) => {
  let connection: PoolClient | undefined
  try {
    connection = await getConnection()
    // Example query - customize based on your needs
    res.json({ message: 'Connected to database', data: [] })
  } catch (error) {
    console.error('Database error:', error)
    res.status(500).json({ error: 'Database connection failed' })
  } finally {
    connection?.release()
  }
})

// Get all products
app.get('/api/products', async (req: Request, res: Response) => {
  let connection: PoolClient | undefined
  try {
    connection = await getConnection()
    await ensureProductsTable(connection)

    // Fetch all products
    const result = await connection.query('SELECT * FROM products ORDER BY "createdAt" DESC')
    res.json(result.rows)
  } catch (error) {
    console.error('Error fetching products:', error)
    res.status(500).json({ error: 'Failed to fetch products' })
  } finally {
    connection?.release()
  }
})

// Create new product endpoint
app.post('/api/products', async (req: Request, res: Response) => {
  let connection: PoolClient | undefined
  try {
    const { name, description, teamName } = req.body

    // Validate input
    if (!name || !description || !teamName) {
      res.status(400).json({ error: 'Missing required fields' })
      return
    }

    connection = await getConnection()
    await ensureProductsTable(connection)

    // Insert the product
    const result = await connection.query(
      'INSERT INTO products (name, description, "teamName") VALUES ($1, $2, $3) RETURNING id',
      [name, description, teamName]
    )

    res.status(201).json({
      id: result.rows[0].id,
      name,
      description,
      teamName,
      message: 'Product created successfully'
    })
  } catch (error) {
    console.error('Error creating product:', error)
    res.status(500).json({ error: 'Failed to create product' })
  } finally {
    connection?.release()
  }
})

// Error handling middleware
app.use((err: Error, req: Request, res: Response) => {
  console.error(err.stack)
  res.status(500).json({ error: 'Internal server error' })
})

// Start server
app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`)
  console.log(`Environment: ${process.env.NODE_ENV}`)
})
