class Invoices::NumberGenerator
  PREFIX = "INV"

  def initialize(workspace)
    @workspace = workspace
  end

  def call
    last_number = @workspace.invoices.maximum(:number) || "#{PREFIX}-000000"
    sequence = last_number.split("-").last.to_i + 1
    "#{PREFIX}-#{sequence.to_s.rjust(6, '0')}"
  rescue StandardError => e
    raise RuntimeError, "Failed to generate invoice number: #{e.message}"
  end
end
