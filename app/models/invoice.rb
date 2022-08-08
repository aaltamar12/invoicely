class Invoice < ApplicationRecord
  belongs_to :workspace
  belongs_to :client
  has_many :line_items, class_name: "InvoiceItem", dependent: :destroy

  monetize :subtotal_cents
  monetize :tax_cents
  monetize :total_cents

  enum status: { draft: "draft", sent: "sent", viewed: "viewed", paid: "paid", overdue: "overdue" }

  validates :due_date, presence: true
  validates :currency, presence: true

  before_save :recalculate_totals

  def overdue?
    !paid? && due_date < Date.current
  end

  def recalculate_totals
    self.subtotal_cents = line_items.sum { |li| li.quantity * li.unit_price_cents }
    self.tax_cents = (subtotal_cents * (tax_rate / 100.0)).round
    self.total_cents = subtotal_cents + tax_cents
  end

  def number
    "INV-#{id.to_s.rjust(5, '0')}"
  end
end
