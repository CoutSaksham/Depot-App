class User < ApplicationRecord
  ADMIN_EMAIL = "admin@depot.com".freeze
  DEFAULT_ROLE = "user".freeze

  enum :preferred_language, {
    english: 0,
    spanish: 1
  }

  has_many :orders, dependent: :restrict_with_error
  has_many :line_items, through: :orders
  has_one :address, dependent: :destroy
  accepts_nested_attributes_for :address
  has_secure_password

  validates :name, presence: true
  validates :email, uniqueness: true,
    format: {
      with: EMAIL_FORMAT,
      message: I18n.t("user.validate.email")
    }

  before_destroy :ensure_admin_is_not_destroyed, prepend: true
  before_update :ensure_admin_is_not_updated
  before_destroy :ensure_an_admin_remains
  before_validation :set_default_role
  after_create_commit :send_welcome_mail

  class Error < StandardError
  end

  private def set_default_role
    self.role ||= DEFAULT_ROLE
  end

  private def ensure_an_admin_remains
    if User.count == 1
      raise Error.new I18n.t("user.validate.last_user")
    end
  end

  private def send_welcome_mail
    UserMailer.greet(self).deliver_now
  end

  private def ensure_admin_is_not_destroyed
    return unless is_admin?

    errors.add(:base, I18n.t("user.validate.admin_delete"))
    throw :abort
  end

  private def ensure_admin_is_not_updated
    return unless was_admin?

    errors.add(:base, I18n.t("user.validate.admin_update"))
    throw :abort
  end

  private def is_admin?
    email == ADMIN_EMAIL
  end

  private def was_admin?
    email_in_database == ADMIN_EMAIL
  end
end
