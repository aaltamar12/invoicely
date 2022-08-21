# Invoicely

SaaS invoicing with PDF generation, payment tracking, and automatic reminders.

## Stack
Ruby 3.1, Rails 7, PostgreSQL, Prawn (PDF), Stripe, Sidekiq

## Setup
```bash
bundle install
cp .env.example .env
bin/rails db:create db:migrate db:seed
bin/rails s
```

## Environment Variables
See `.env.example`.
