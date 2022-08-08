module Invoices
  class GeneratePdf
    def initialize(invoice)
      @invoice = invoice
    end

    def call
      Prawn::Document.new do |pdf|
        header(pdf)
        client_section(pdf)
        line_items_table(pdf)
        totals(pdf)
        footer(pdf)
      end.render
    end

    private

    def header(pdf)
      pdf.text @invoice.workspace.name, size: 24, style: :bold
      pdf.text "Invoice #{@invoice.number}", size: 14, color: "666666"
      pdf.text "Date: #{@invoice.created_at.strftime('%B %d, %Y')}"
      pdf.text "Due: #{@invoice.due_date.strftime('%B %d, %Y')}"
      pdf.move_down 20
    end

    def line_items_table(pdf)
      data = [["Description", "Qty", "Unit Price", "Total"]]
      @invoice.line_items.each do |item|
        data << [item.description, item.quantity, "$#{item.unit_price_cents / 100.0}", "$#{item.total_cents / 100.0}"]
      end
      pdf.table(data, header: true, width: pdf.bounds.width)
    end

    def totals(pdf)
      pdf.move_down 10
      pdf.text "Subtotal: $#{@invoice.subtotal_cents / 100.0}", align: :right
      pdf.text "Tax (#{@invoice.tax_rate}%): $#{@invoice.tax_cents / 100.0}", align: :right
      pdf.text "Total: $#{@invoice.total_cents / 100.0}", size: 14, style: :bold, align: :right
    end

    def client_section(pdf)
      pdf.text "Bill To:", style: :bold
      pdf.text @invoice.client.name
      pdf.text @invoice.client.email
      pdf.move_down 15
    end

    def footer(pdf)
      pdf.number_pages "Page <page> of <total>", at: [0, 0]
    end
  end
end
