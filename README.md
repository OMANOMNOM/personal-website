# Personal Website

A Django-based personal website with blog, linktree, and portfolio features. Built with Docker for easy development and deployment.

## Features

- **Blog**: Write and publish blog posts
- **Linktree**: Curated collection of links
- **Portfolio**: Showcase your work and projects
- **Responsive Design**: Mobile-friendly interface
- **Docker Support**: Containerized development and production deployment
- **SSL Ready**: Automatic HTTPS with Let's Encrypt certificates

## Project Structure

```
personal-website/
├── backend/personalwebsite/     # Django project
│   ├── blog/                    # Blog app
│   ├── linktree/                # Linktree app
│   ├── website/                 # Main website app
│   ├── personalwebsite/         # Project settings
│   └── manage.py
├── proxy/                       # Nginx proxy with SSL
│   ├── nginx/                   # Nginx configuration templates
│   ├── certbot/                 # SSL certificate setup
│   └── run.sh                   # Proxy startup script
├── Dockerfile                   # Main application container
├── docker-compose.yml           # Development environment
├── docker-compose-deploy.yml    # Production deployment
├── requirements.txt             # Python dependencies
└── README.md
```

## Prerequisites

- Docker and Docker Compose
- Python 3.13+ (for local development)
- Git

## Quick Start with Docker (Recommended)

### Development

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd personal-website
   ```

2. **Start development environment**
   ```bash
   docker-compose up --build
   ```

3. **Access the application**
   - Website: http://localhost:8000
   - Admin panel: http://localhost:8000/admin/

4. **Create admin user** (in a new terminal)
   ```bash
   docker-compose exec app-development python manage.py createsuperuser
   ```

### Production Deployment

1. **Set environment variables**
   Create a `.env` file in the project root:
   ```env
   SECRET_KEY=your-secret-key-here
   ALLOWED_HOSTS=yourdomain.com,www.yourdomain.com
   DOMAIN=yourdomain.com
   ACME_DEFAULT_EMAIL=your-email@example.com
   ```

2. **Deploy with Docker Compose**
   ```bash
   docker-compose -f docker-compose-deploy.yml run --rm certbot /opt/certify-init.sh
   ```
   Theoretically you only ever need to run this command once, to create certbot details and get our first certifiate. From then on you can just renew. 

3. **Run database migrations**
   ```bash
   docker-compose -f docker-compose-deploy.yml exec app python manage.py migrate
   ```

4. **Create admin user**
   ```bash
   docker-compose -f docker-compose-deploy.yml exec app python manage.py createsuperuser
   ```

5. **Restart the server**
    Now that we have the certifcates we stop the server as it is using HTTP. Restarting the server should cause it to switch to HTTPs
   ```bash
   docker-compose -f docker-compose.deploy.yml down
   docker-compose -f docker-compose.deploy.yml up
   ```

## Local Development (Without Docker)

1. **Set up virtual environment**
   ```bash
   python -m venv personal-website-env
   # On Windows:
   personal-website-env\Scripts\activate
   # On macOS/Linux:
   source personal-website-env/bin/activate
   ```

2. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Set up database**
   ```bash
   cd backend/personalwebsite
   python manage.py migrate
   ```

4. **Create admin user**
   ```bash
   python manage.py createsuperuser
   ```

5. **Run development server**
   ```bash
   python manage.py runserver
   ```

6. **Access the application**
   - Website: http://127.0.0.1:8000
   - Admin panel: http://127.0.0.1:8000/admin/

## Available Commands

### Django Management Commands

```bash
# Run development server
python manage.py runserver

# Create database migrations
python manage.py makemigrations

# Apply migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Collect static files for production
python manage.py collectstatic
```

### Docker Commands

```bash
# Development
docker-compose up --build          # Build and start development environment
docker-compose down                # Stop development environment
docker-compose logs                # View logs
docker-compose exec app-development bash  # Access container shell

# Production
docker-compose -f docker-compose-deploy.yml up --build -d    # Deploy
docker-compose -f docker-compose-deploy.yml down             # Stop production
docker-compose -f docker-compose-deploy.yml logs             # View production logs
```

## Configuration

### Environment Variables

- `SECRET_KEY`: Django secret key (required for production)
- `ALLOWED_HOSTS`: Comma-separated list of allowed hostnames
- `DOMAIN`: Your domain name (for SSL setup)
- `ACME_DEFAULT_EMAIL`: Email for Let's Encrypt certificates

### Django Settings

The project uses different settings files:
- `settings/base.py`: Base configuration
- `settings/settings_dev.py`: Development settings
- `settings/settings_prod.py`: Production settings

## Apps Overview

### Website App
Main website functionality including homepage and portfolio.

### Blog App
Full-featured blog with posts, categories, and rich text editing.

### Linktree App
Simple linktree-style page for social media links and important URLs.

## Deployment Notes

- The production setup uses Gunicorn as the WSGI server
- Static files are served by Nginx
- SSL certificates are managed by Certbot
- Database is SQLite (suitable for small to medium sites)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with Docker: `docker-compose up --build`
5. Submit a pull request

## License

[Add your license information here]
