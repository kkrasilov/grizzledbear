class Event < ApplicationRecord
  has_many :requests, dependent: :destroy
  has_many :categories, dependent: :destroy

  # Ransack configuration
  def self.ransackable_attributes(auth_object = nil)
    ["title", "date_start", "kind"]
  end

  enum kind: {
    pedal_storm: 'pedal_storm',
    malachite_kids: 'malachite_kids',
    xco: 'xco',
    marathon: 'marathon',
    prolog: 'prolog',
    malachite: 'malachite',
    malachite_run: 'malachite_run',
    downhill: 'downhill',
    never_freeze: 'never_freeze'
  }

  scope :malachite_kids_current, -> { malachite_kids.last }
  scope :pedal_storm_current, -> { pedal_storm.last }
  scope :xco_current, -> { xco.last }
  scope :prolog_current, -> { prolog.last }
  scope :marathon_current, -> { marathon.last }
  scope :malachite_current, -> { malachite.last }
  scope :malachite_run_current, -> { malachite_run.last }
  scope :downhill_current, -> { downhill.last }
  scope :never_freeze_current, -> { never_freeze.last }
end
