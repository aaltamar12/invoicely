class InvoiceSerializer
  FIELDS = %i[id number status total_cents currency due_date issued_at paid_at overdue_at].freeze

  def initialize(invoice)
    @invoice = invoice
  end

  def as_json(*)
    FIELDS.each_with_object({}) { |f, h| h[f] = @invoice.public_send(f) }.merge(
      client:     @invoice.client&.slice(:id, :name, :email),
      line_items: @invoice.line_items.map { |li| li.slice(:description, :quantity, :unit_price_cents) }
    )
  end
end
