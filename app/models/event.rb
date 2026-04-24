class Event < ApplicationRecord
  has_many :riders, dependent: :destroy

  # Ransack configuration
  def self.ransackable_attributes(auth_object = nil)
    ["title", "date_start", "kind"]
  end

  enum kind: {
    pedal_storm: 'pedal_storm'
  }
end
