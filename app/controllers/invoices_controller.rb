class InvoicesController < ApplicationController
  before_action :set_invoice, only: [:show, :send_invoice, :download, :mark_paid]

  def index
    invoices = current_workspace.invoices.order(created_at: :desc)
    render json: invoices
  end

  def create
    invoice = current_workspace.invoices.create!(invoice_params)
    render json: invoice, status: :created
  end

  def send_invoice
    @invoice.update!(status: :sent)
    InvoiceMailerJob.perform_async(@invoice.id)
    render json: { message: "Invoice sent to #{@invoice.client.email}" }
  end

  def download
    pdf = Invoices::GeneratePdf.new(@invoice).call
    send_data pdf, filename: "#{@invoice.number}.pdf", type: "application/pdf"
  end

  def mark_paid
    @invoice.update!(status: :paid, paid_at: Time.current)
    render json: @invoice
  end

  private

  def set_invoice
    @invoice = current_workspace.invoices.find(params[:id])
  end

  def invoice_params
    params.require(:invoice).permit(:client_id, :due_date, :tax_rate, :currency,
      line_items_attributes: [:description, :quantity, :unit_price_cents])
  end
end
