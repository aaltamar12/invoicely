class InvoicesListingQuery
  def initialize(scope = Invoice.all)
    @scope = scope
  end

  def call
    @scope
      .includes(:client, :owner, :line_items)
      .order(issued_at: :desc)
  end
end
