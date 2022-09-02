require "rails_helper"

RSpec.describe Invoice, type: :model do
  subject(:invoice) { build(:invoice) }

  describe "validations" do
    it { is_expected.to validate_presence_of(:number) }
    it { is_expected.to validate_presence_of(:status) }
    it { is_expected.to validate_presence_of(:due_date) }
    it { is_expected.to validate_numericality_of(:total_cents).is_greater_than(0) }
  end

  describe "associations" do
    it { is_expected.to belong_to(:client) }
    it { is_expected.to belong_to(:owner) }
    it { is_expected.to have_many(:line_items) }
  end

  describe "#overdue?" do
    it "returns true when due_date is past and unpaid" do
      invoice.due_date = 1.day.ago
      invoice.status   = "sent"
      expect(invoice.overdue?).to be true
    end
  end
end
