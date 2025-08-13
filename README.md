# Bridge

A modern Rails 7.1 application built with Ruby 3.3, featuring authentication, background job processing, multi-tenancy, and more.

## Features

- **Rails 7.1** with Ruby 3.3
- **PostgreSQL** database
- **Devise** for authentication
- **Sidekiq** for background job processing
- **Redis** for caching and job queues
- **Tailwind CSS** for styling
- **Hotwire** (Turbo + Stimulus) for modern JavaScript
- **RSpec** for testing
- **ViewComponent** for reusable UI components
- **PaperTrail** for version tracking
- **ActsAsTenant** for multi-tenancy
- **Liquid** template engine
- **Grover** for PDF generation
- **CombinePDF** for PDF manipulation
- **ActiveStorage** with S3 support

## Prerequisites

- Ruby 3.3.0
- Node.js 18+
- Yarn
- PostgreSQL
- Redis
- Docker and Docker Compose (optional)

## Setup

### Local Development

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd bridge
   ```

2. **Install Ruby dependencies**
   ```bash
   bundle install
   ```

3. **Install Node.js dependencies**
   ```bash
   yarn install
   ```

4. **Set up environment variables**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

5. **Set up the database**
   ```bash
   rails db:create
   rails db:migrate
   ```

6. **Start the application**
   ```bash
   bin/dev
   ```

### Docker Development

1. **Set environment variables**
   ```bash
   export AWS_ACCESS_KEY_ID=your_access_key
   export AWS_SECRET_ACCESS_KEY=your_secret_key
   export AWS_REGION=us-east-1
   export AWS_S3_BUCKET=your_bucket_name
   ```

2. **Start services**
   ```bash
   docker-compose up -d
   ```

3. **Set up the database**
   ```bash
   docker-compose exec web rails db:create db:migrate
   ```

4. **Access the application**
   - Web: http://localhost:3000
   - Sidekiq UI: http://localhost:3000/admin/sidekiq

## Environment Variables

Create a `.env` file with the following variables:

```bash
# Database
DATABASE_URL=postgresql://postgres:password@localhost:5432/bridge_development

# Redis
REDIS_URL=redis://localhost:6379/0

# AWS S3
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key
AWS_REGION=us-east-1
AWS_S3_BUCKET=your_bucket_name

# Rails
SECRET_KEY_BASE=your_secret_key_base
```

## Testing

Run the test suite:

```bash
# Run all tests
bundle exec rspec

# Run specific test files
bundle exec rspec spec/models/
bundle exec rspec spec/controllers/

# Run with coverage
COVERAGE=true bundle exec rspec
```

## Code Quality

Run code quality checks:

```bash
# RuboCop
bundle exec rubocop

# Auto-correct RuboCop violations
bundle exec rubocop -a
```

## Background Jobs

Start Sidekiq worker:

```bash
# Local
bundle exec sidekiq

# Docker
docker-compose up worker
```

## Multi-tenancy

The application uses ActsAsTenant for multi-tenancy. Configure your models:

```ruby
class YourModel < ApplicationRecord
  acts_as_tenant :account
end
```

## PDF Generation

Use Grover for HTML to PDF conversion:

```ruby
html_content = render_to_string(template: 'path/to/template')
pdf = Grover.new(html_content).to_pdf
```

## View Components

Create reusable UI components:

```bash
rails generate component Button text:string variant:string
```

## Deployment

### Docker Production

1. **Build the image**
   ```bash
   docker build -t bridge .
   ```

2. **Run with environment variables**
   ```bash
   docker run -p 3000:3000 \
     -e RAILS_ENV=production \
     -e DATABASE_URL=your_db_url \
     -e REDIS_URL=your_redis_url \
     bridge
   ```

### Traditional Deployment

1. **Set production environment variables**
2. **Run database migrations**
3. **Precompile assets**
4. **Start the application server**

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support and questions, please open an issue on GitHub.
