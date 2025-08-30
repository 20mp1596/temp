# 🐳 Auto Sentry Docker Setup Guide

Welcome to the Auto Sentry project! This guide will help you set up the complete development environment using Docker.

## 📋 Prerequisites

Before you begin, make sure you have the following installed:

- **Docker** (v20.10+)
- **Docker Compose** (v2.0+)
- **Git**
- A **Gmail account** with App Password enabled
- **NVD API Key** (optional but recommended for Week 4 features)

## 🚀 Quick Start

### Step 1: Clone the Repository

```

### Step 2: Create Environment File

```bash
# Copy the environment template
cp .env.example .env

# Edit the environment file with your configurations
nano .env
```

**Important Environment Variables to Configure:**

```bash
# Email Configuration (Required for notifications)
SENDER=your-email@gmail.com
APP_PASSWORD=your-gmail-app-password

# NVD API Key (Required for Week 4 threat feeds)
NVD_API_KEY=your-nvd-api-key-here
```

### Step 3: Set Up Gmail App Password

1. Go to [Google Account Settings](https://myaccount.google.com/)
2. Navigate to **Security** → **App passwords**
3. Generate a new app password for "Auto Sentry"
4. Copy the password to your `.env` file

### Step 4: Get NVD API Key (Optional)

1. Visit [NVD API Key Request](https://nvd.nist.gov/developers/request-an-api-key)
2. Fill out the form with your organization details
3. Check the "Terms of Use" agreement
4. You'll receive an email with a single-use link to activate your API key
5. Add the key to your `.env` file

### Step 5: Build and Run with Docker Compose

```bash
# Build and start all services
docker-compose up --build

# Or run in detached mode (background)
docker-compose up --build -d
```

## 📊 Services Overview

After running `docker-compose up`, you'll have these services running:

| Service | Port | Description |
|---------|------|-------------|
| **Auto Sentry Web** | 8000 | Django application |
| **MySQL Database** | 3306 | Primary database |
| **OWASP ZAP** | 8080 | Vulnerability scanner |
| **Redis Cache** | 6379 | Caching service |

## 🔗 Access URLs

- **Auto Sentry Application**: http://localhost:8000
- **Django Admin**: http://localhost:8000/admin
- **OWASP ZAP UI**: http://localhost:8080
- **API Documentation**: http://localhost:8000/api/

## 👤 Default Login Credentials

The setup automatically creates a superuser:
- **Username**: `admin`
- **Password**: `admin123`
- **Email**: `admin@autosentry.com`

## 🧪 Testing the Setup

### 1. Test the Web Application
```bash
curl http://localhost:8000
```

### 2. Test User Registration
```bash
curl -X POST http://localhost:8000/api/users/register/ \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "testpass123",
    "role": "student"
  }'
```



### 3. Test Vulnerability Scan
```bash
curl -X POST http://localhost:8000/api/scan/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Token YOUR_TOKEN_HERE" \
  -d '{"url": "http://testphp.vulnweb.com"}'

```

$login = Invoke-RestMethod `
  -Uri "http://localhost:8000/api/auth/login/" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{"username":"testuser","password":"testpass123"}'
$token = $login.access
Invoke-RestMethod -Uri http://localhost:8000/api/scan/ -Method POST -ContentType "application/json" `
  -Headers @{ Authorization = "Bearer $token" } `
  -Body '{"url":"http://testphp.com"}'

### 5. Test Email Notifications
- Register a new user with your email
- Check if you receive a welcome email

## 🛠️ Development Workflow

### Working on Your Branch (cucia)

```bash
# Switch to your branch
git checkout cucia

# Make your changes
# ... code changes ...

# Test your changes
docker-compose restart web

# Commit and push
git add .
git commit -m "Week 4: Implement NVD API integration"
git push origin cucia
```

### Viewing Logs

```bash
# View all service logs
docker-compose logs

# View specific service logs
docker-compose logs web
docker-compose logs mysql
docker-compose logs zap
```

### Rebuilding After Changes

```bash
# Rebuild specific service
docker-compose build web

# Rebuild and restart
docker-compose up --build web
```

## 🔧 Troubleshooting

### Common Issues

1. **Port Already in Use**
   ```bash
   # Kill processes using the ports
   sudo lsof -ti:8000,3306,8080,6379 | xargs kill -9
   ```

2. **Database Connection Issues**
   ```bash
   # Reset the database
   docker-compose down -v
   docker-compose up --build
   ```

3. **ZAP Not Starting**
   ```bash
   # Check ZAP logs
   docker-compose logs zap
   
   # Restart ZAP
   docker-compose restart zap
   ```

4. **Email Not Sending**
   - Verify Gmail App Password is correct
   - Check your Gmail account security settings
   - Review the application logs: `docker-compose logs web`

### Useful Commands

```bash
# Stop all services
docker-compose down

# Remove all data (reset everything)
docker-compose down -v

# Access Django shell
docker-compose exec web python manage.py shell

# Run Django management commands
docker-compose exec web python manage.py createsuperuser

# Access MySQL database
docker-compose exec mysql mysql -u autosentry_user -p autosentry_db
```

## 📁 Project Structure

```
test-/
├── server/                     # Django application
│   ├── autosentry/            # Main Django project
│   ├── usermanagement/        # User management app
│   ├── vulnerability_scan/    # OWASP ZAP integration
│   ├── email_comms/          # Email notifications
│   ├── utilities/            # Helper functions
│   └── requirements.txt      # Python dependencies
├── docker-compose.yml        # Docker services configuration
├── Dockerfile               # Django app container
├── entrypoint.sh           # Container startup script
├── .env.example           # Environment variables template
└── README-Docker.md       # This file
```

## 🎯 Current Implementation Status

### ✅ Completed Features (Weeks 1-3 + Week 4 Partial)

- **Infrastructure**: Django + MySQL + Docker setup
- **User Management**: Registration, authentication, JWT tokens
- **Vulnerability Scanning**: OWASP ZAP integration with automated reports
- **Email Notifications**: Welcome emails and scan report delivery
- **Data Processing**: JSON to CSV conversion for scan results

### 🔄 Week 4 In Progress

- **NVD API Integration**: Real-time CVE data fetching
- **Threat Intelligence**: Automated vulnerability monitoring

### 🚀 Next Steps (Week 5)

- **Clone Detection**: Web crawler for malicious site identification
- **Similarity Detection**: Algorithm implementation for website comparison

## 🆘 Need Help?

If you encounter any issues:

1. Check the troubleshooting section above
2. Review the Docker logs: `docker-compose logs`
3. Ensure all environment variables are properly configured
4. Verify your network connection and firewall settings

## 🎉 Ready to Contribute!

Once your Docker environment is running successfully, you're ready to:

1. **Implement Week 4 NVD API integration**
2. **Add threat intelligence features**
3. **Prepare for Week 5 clone detection implementation**

