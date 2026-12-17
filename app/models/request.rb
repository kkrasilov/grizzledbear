class Request < ApplicationRecord
  belongs_to :event
  belongs_to :category
  
  before_save :upcase_team
  before_validation :downcase_email

  # Ransack configuration
  def self.ransackable_attributes(auth_object = nil)
    ["category_id", "event_id", "gender", "paid", "created_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["event", "category"]
  end

  enum gender: {
    male: 'male',
    female: 'female'
  }

  validates :name, presence: true
  validates :last_name, presence: true
  validates :email, presence: true,
                     uniqueness: { scope: :event_id, case_sensitive: true, message: "уже зарегистрирован(а) на эту гонку" }
  validates :phone, presence: true
  validates :birthday, presence: true
  validates :gender, presence: true
  validates :category_id, presence: true
  validates :accepted_rules, acceptance: true
  
  private
  
  def upcase_team
    self.team = team.upcase if team.present?
  end

  def downcase_email
    self.email = email.downcase if email.present?
  end
end
