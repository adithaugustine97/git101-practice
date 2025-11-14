#!/usr/bin/env python3
"""
Example script to test PostgreSQL connection using Python
Requires: psycopg2-binary, python-dotenv
"""

import os
import sys
from dotenv import load_dotenv

try:
    import psycopg2
except ImportError:
    print("Error: psycopg2-binary is not installed")
    print("Install it with: pip3 install -r requirements.txt")
    sys.exit(1)

# Load environment variables
load_dotenv()

def test_connection():
    """Test PostgreSQL database connection"""
    try:
        # Get connection details from environment
        conn = psycopg2.connect(
            host=os.getenv('POSTGRES_HOST', 'localhost'),
            port=os.getenv('POSTGRES_PORT', '5432'),
            database=os.getenv('POSTGRES_DB', 'git101_db'),
            user=os.getenv('POSTGRES_USER', 'postgres'),
            password=os.getenv('POSTGRES_PASSWORD', 'postgres')
        )
        
        print("✅ Successfully connected to PostgreSQL!")
        
        # Test query
        cursor = conn.cursor()
        cursor.execute('SELECT version();')
        version = cursor.fetchone()
        print(f"\nPostgreSQL version:")
        print(f"  {version[0]}")
        
        # Query sample data
        cursor.execute('SELECT COUNT(*) FROM users;')
        count = cursor.fetchone()[0]
        print(f"\nUsers table contains {count} records")
        
        # Show sample data
        cursor.execute('SELECT username, email FROM users LIMIT 5;')
        users = cursor.fetchall()
        
        if users:
            print("\nSample users:")
            for username, email in users:
                print(f"  - {username}: {email}")
        
        cursor.close()
        conn.close()
        
        print("\n✅ Database connection test completed successfully!")
        return True
        
    except psycopg2.Error as e:
        print(f"❌ Error connecting to PostgreSQL: {e}")
        print("\nTroubleshooting:")
        print("  1. Ensure PostgreSQL is running: docker-compose ps")
        print("  2. Check your .env file configuration")
        print("  3. Verify connection details match your setup")
        return False
    except Exception as e:
        print(f"❌ Unexpected error: {e}")
        return False

if __name__ == "__main__":
    print("="*50)
    print("PostgreSQL Connection Test")
    print("="*50)
    test_connection()
