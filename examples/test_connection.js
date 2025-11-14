#!/usr/bin/env node
/**
 * Example script to test PostgreSQL connection using Node.js
 * Requires: pg, dotenv
 */

require('dotenv').config();
const { Pool } = require('pg');

// Create connection pool
const pool = new Pool({
  host: process.env.POSTGRES_HOST || 'localhost',
  port: process.env.POSTGRES_PORT || 5432,
  database: process.env.POSTGRES_DB || 'git101_db',
  user: process.env.POSTGRES_USER || 'postgres',
  password: process.env.POSTGRES_PASSWORD || 'postgres',
});

async function testConnection() {
  console.log('='.repeat(50));
  console.log('PostgreSQL Connection Test');
  console.log('='.repeat(50));

  try {
    // Test connection
    const client = await pool.connect();
    console.log('✅ Successfully connected to PostgreSQL!\n');

    // Get version
    const versionResult = await client.query('SELECT version();');
    console.log('PostgreSQL version:');
    console.log(`  ${versionResult.rows[0].version}\n`);

    // Query sample data
    const countResult = await client.query('SELECT COUNT(*) FROM users;');
    const count = countResult.rows[0].count;
    console.log(`Users table contains ${count} records\n`);

    // Show sample data
    const usersResult = await client.query('SELECT username, email FROM users LIMIT 5;');
    
    if (usersResult.rows.length > 0) {
      console.log('Sample users:');
      usersResult.rows.forEach(user => {
        console.log(`  - ${user.username}: ${user.email}`);
      });
    }

    client.release();
    console.log('\n✅ Database connection test completed successfully!');
    
  } catch (err) {
    console.error('❌ Error connecting to PostgreSQL:', err.message);
    console.error('\nTroubleshooting:');
    console.error('  1. Ensure PostgreSQL is running: docker-compose ps');
    console.error('  2. Check your .env file configuration');
    console.error('  3. Verify connection details match your setup');
  } finally {
    await pool.end();
  }
}

// Run the test
testConnection();
