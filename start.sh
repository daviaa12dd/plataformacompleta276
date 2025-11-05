#!/bin/bash

# User credentials - must be set via environment variables in Replit Secrets
# These are required for the initial admin user
if [ -z "$CLIENT_LOGIN_EMAIL" ]; then
  export CLIENT_LOGIN_EMAIL="admin@example.com"
fi

if [ -z "$CLIENT_LOGIN_PASSWORD_HASH" ]; then
  # Default hash for password: "admin123" - CHANGE THIS IN PRODUCTION
  export CLIENT_LOGIN_PASSWORD_HASH="\$2b\$10\$HqfozApCUbsLifSlhig9yOkjZDj4cXDHIrGVRzO4mEl5OAu1IMkLS"
fi

if [ -z "$CLIENT_USER_NAME" ]; then
  export CLIENT_USER_NAME="Admin User"
fi

if [ -z "$CLIENT_COMPANY_NAME" ]; then
  export CLIENT_COMPANY_NAME="My Company"
fi

if [ -z "$CLIENT_PLAN_TYPE" ]; then
  export CLIENT_PLAN_TYPE="pro"
fi

# JWT Secret is required - check if it's set
if [ -z "$JWT_SECRET" ]; then
  echo "❌ ERROR: JWT_SECRET environment variable is required"
  echo "Please set JWT_SECRET in your Replit Secrets"
  exit 1
fi

# SESSION_SECRET is auto-configured by Replit, but verify it exists
if [ -z "$SESSION_SECRET" ]; then
  echo "⚠️  WARNING: SESSION_SECRET not set, using auto-generated value"
  export SESSION_SECRET="${SESSION_SECRET:-$(openssl rand -base64 32)}"
fi

# Start the integrated server (includes Vite middleware + Express backend)
echo "🚀 Starting integrated server (Express + Vite) on port 5000..."
echo "👤 User configured: $CLIENT_LOGIN_EMAIL"
PORT=5000 NODE_ENV=development npx tsx server/index.ts
