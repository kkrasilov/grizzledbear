class Category < ApplicationRecord
  belongs_to :event
  has_many :requests, dependent: :nullify
end


