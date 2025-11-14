# PostgreSQL Setup Guide

## Quick Setup (Recommended)

```bash
# Run the automated setup script
./setup.sh
```

## Manual Setup Steps

### Step 1: Configure Environment
```bash
cp .env.example .env
# Edit .env if you need custom settings
```

### Step 2: Start PostgreSQL
```bash
docker-compose up -d
```

### Step 3: Verify Installation
```bash
# Check if container is running
docker ps | grep postgres

# Check logs
docker-compose logs postgres
```

## Testing the Connection

### Using Python
```bash
# Install dependencies first
pip3 install -r requirements.txt

# Run test script
python3 examples/test_connection.py
```

### Using Node.js
```bash
# Install dependencies first
npm install

# Run test script
node examples/test_connection.js
```

## Common Commands

### Database Operations
```bash
# Start database
docker-compose up -d

# Stop database
docker-compose down

# View logs
docker-compose logs -f postgres

# Reset database (deletes all data)
docker-compose down -v && docker-compose up -d
```

### NPM Scripts (if using Node.js)
```bash
npm run db:up      # Start database
npm run db:down    # Stop database
npm run db:logs    # View logs
npm run db:reset   # Reset database
```

### Connecting to PostgreSQL CLI
```bash
# Connect to database
docker exec -it git101-postgres psql -U postgres -d git101_db

# Inside psql:
\dt              # List all tables
\d users         # Describe users table
SELECT * FROM users;  # Query data
\q               # Quit
```

## Default Configuration

- **Host:** localhost
- **Port:** 5432
- **Database:** git101_db
- **Username:** postgres
- **Password:** postgres

**Connection String:**
```
postgresql://postgres:postgres@localhost:5432/git101_db
```

## Troubleshooting

### Port 5432 Already in Use
Edit `.env` and change the port:
```env
POSTGRES_PORT=5433
```
Then restart: `docker-compose down && docker-compose up -d`

### Permission Denied on setup.sh
```bash
chmod +x setup.sh
```

### Container Won't Start
```bash
# Check Docker is running
docker ps

# Check logs for errors
docker-compose logs postgres

# Remove old containers and volumes
docker-compose down -v
docker-compose up -d
```

### Connection Refused
1. Ensure container is running: `docker ps`
2. Check port mapping: `docker port git101-postgres`
3. Verify .env configuration matches your setup
4. Wait a few seconds for PostgreSQL to initialize

## File Structure

```
.
├── .env.example          # Environment template
├── .gitignore           # Files to ignore
├── docker-compose.yml   # PostgreSQL container config
├── setup.sh            # Automated setup script
├── requirements.txt    # Python dependencies
├── package.json        # Node.js dependencies
├── init-scripts/       # Database initialization
│   └── 01-init.sql    # Initial schema
├── examples/           # Connection examples
│   ├── test_connection.py
│   └── test_connection.js
├── README.md          # Main documentation
└── SETUP_GUIDE.md    # This file
```

## Next Steps

1. Customize `init-scripts/01-init.sql` with your schema
2. Update dependencies in `requirements.txt` or `package.json`
3. Modify `.env` for your specific needs
4. Add your application code

## Additional Resources

- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [psycopg2 Documentation](https://www.psycopg.org/docs/)
- [node-postgres Documentation](https://node-postgres.com/)
