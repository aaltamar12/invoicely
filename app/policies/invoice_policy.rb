class InvoicePolicy
  attr_reader :user, :invoice

  def initialize(user, invoice)
    @user    = user
    @invoice = invoice
  end

  def show?    = owns_invoice? || admin?
  def create?  = authenticated?
  def update?  = (owns_invoice? && draft?) || admin?
  def destroy? = (owns_invoice? && draft?) || admin?
  def send?    = owns_invoice? || admin?
  def mark_paid? = admin?

  private

  def admin?         = user.role == "admin"
  def authenticated? = !user.nil?
  def owns_invoice?  = invoice.owner_id == user.id
  def draft?         = invoice.status == "draft"
end
