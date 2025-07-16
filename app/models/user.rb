class User < ApplicationRecord
    before_save :downcase_email
    validates :name, presence: true, length: { maximum: 50 }
    validates :email, presence: true, uniqueness: true
    has_secure_password

    def downcase_email
        self.email.downcase!
    end
end
