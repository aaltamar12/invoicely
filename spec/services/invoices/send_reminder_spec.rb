require "rails_helper"

RSpec.describe Invoices::SendReminder, "#call" do
  let(:invoice) { create(:invoice, status: "sent", due_date: 1.day.ago, reminder_sent_at: nil) }

  subject(:service) { described_class.new(invoice: invoice) }

  it "sets reminder_sent_at" do
    service.call
    expect(invoice.reload.reminder_sent_at).not_to be_nil
  end

  describe "reminder already sent" do
    before { invoice.update!(reminder_sent_at: 1.hour.ago) }

    it "returns nil" do
      expect(service.call).to be_nil
    end
  end
end
