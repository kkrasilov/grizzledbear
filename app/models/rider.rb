class Rider < ApplicationRecord
  belongs_to :event

  # Ransack configuration
  def self.ransackable_attributes(auth_object = nil)
    ["category_title", "event_id", "gender", "created_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["event"]
  end

  enum gender: {
    male: 'male',
    female: 'female'
  }

  validates :name, presence: true
  validates :last_name, presence: true
  validates :email, presence: true
  validates :phone, presence: true
  validates :birthday, presence: true
  validates :gender, presence: true
  validates :category_title, presence: true
  validates :accepted_rules, acceptance: true
end
