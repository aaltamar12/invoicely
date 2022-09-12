require "csv"

class Invoices::CsvExporter
  HEADERS = %w[id number client_email status total_cents currency due_date issued_at paid_at].freeze

  def initialize(invoices)
    @invoices = invoices.includes(:client)
  end

  def call
    CSV.generate(headers: true) do |csv|
      csv << HEADERS
      @invoices.each do |inv|
        csv << [inv.id, inv.number, inv.client&.email, inv.status,
                inv.total_cents, inv.currency, inv.due_date, inv.issued_at, inv.paid_at]
      end
    end
  end
end
