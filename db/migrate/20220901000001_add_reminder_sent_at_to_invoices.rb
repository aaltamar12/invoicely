class AddReminderSentAtToInvoices < ActiveRecord::Migration[7.0]
  def change
    add_column :invoices, :reminder_sent_at, :datetime
    add_column :invoices, :overdue_at, :datetime
    add_index  :invoices, :overdue_at
    add_index  :invoices, :status
  end
end
