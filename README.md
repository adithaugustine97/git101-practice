# git101-practice

A practice repository with PostgreSQL and local development environment setup.

## Prerequisites

Before setting up the local environment, ensure you have the following installed:

- **Docker** (required) - [Install Docker](https://docs.docker.com/get-docker/)
- **Docker Compose** (required) - Usually included with Docker Desktop
- **Python 3.x** (optional) - For Python projects
- **Node.js & npm** (optional) - For Node.js projects

## Quick Start

Run the automated setup script:

```bash
chmod +x setup.sh
./setup.sh
```

This script will:
- Check for required dependencies (Docker, Docker Compose)
- Create environment configuration from template
- Install Python/Node.js dependencies (if applicable)
- Start PostgreSQL database using Docker Compose

## Manual Setup

If you prefer to set up manually:

### 1. Environment Configuration

Copy the example environment file and customize it:

```bash
cp .env.example .env
```

Edit `.env` to configure your database settings:
```env
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
POSTGRES_DB=git101_db
POSTGRES_PORT=5432
POSTGRES_HOST=localhost
```

### 2. Install Dependencies

#### For Python Projects:
```bash
pip3 install -r requirements.txt
```

#### For Node.js Projects:
```bash
npm install
```

### 3. Start PostgreSQL

Using Docker Compose:
```bash
docker-compose up -d
```

Or using npm scripts:
```bash
npm run db:up
```

## PostgreSQL Connection

Once the database is running, you can connect using:

- **Host:** localhost
- **Port:** 5432
- **Database:** git101_db
- **User:** postgres
- **Password:** postgres

**Connection String:**
```
postgresql://postgres:postgres@localhost:5432/git101_db
```

## Database Management

### Start Database
```bash
docker-compose up -d
# or
npm run db:up
```

### Stop Database
```bash
docker-compose down
# or
npm run db:down
```

### View Logs
```bash
docker-compose logs -f postgres
# or
npm run db:logs
```

### Reset Database (Delete all data)
```bash
docker-compose down -v && docker-compose up -d
# or
npm run db:reset
```

### Connect to PostgreSQL CLI
```bash
docker exec -it git101-postgres psql -U postgres -d git101_db
```

## Project Structure

```
.
├── .env.example          # Environment variables template
├── .gitignore           # Git ignore rules
├── docker-compose.yml   # Docker Compose configuration for PostgreSQL
├── setup.sh            # Automated setup script
├── requirements.txt    # Python dependencies
├── package.json        # Node.js dependencies and scripts
├── init-scripts/       # SQL scripts run on database initialization
│   └── 01-init.sql    # Initial database schema and sample data
└── README.md          # This file
```

## Initial Database Schema

The database includes a sample `users` table:

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Sample data is automatically inserted when the database is first created.

## Troubleshooting

### Port Already in Use
If port 5432 is already in use, modify the `POSTGRES_PORT` in your `.env` file:
```env
POSTGRES_PORT=5433
```

Then restart the database:
```bash
docker-compose down && docker-compose up -d
```

### Database Connection Issues
1. Ensure Docker is running
2. Check container status: `docker ps`
3. View logs: `docker-compose logs postgres`
4. Verify environment variables in `.env` file

### Reset Everything
To completely reset the database and start fresh:
```bash
docker-compose down -v
rm -rf postgres_data
docker-compose up -d
```

## Contributing

Feel free to modify the configuration files according to your project needs:
- Update `init-scripts/01-init.sql` for custom database schema
- Modify `requirements.txt` for Python dependencies
- Update `package.json` for Node.js dependencies

## License

This is a practice repository. Use freely for learning purposes.