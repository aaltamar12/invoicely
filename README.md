# Invoicing SaaS

Generate, send, and track invoices with PDF export and payment links.

## Stack
- Ruby 3.2 / Rails 7
- PostgreSQL
- Prawn PDF generation
- Stripe payment links

## Invoice Lifecycle
draft → sent → viewed → paid / overdue

## Setup
```bash
bundle install && rails db:create db:migrate && rails s
```
