class Report < ApplicationRecord
  has_one_attached :photo

  INCIDENT_TYPES = %w[traffic_jam accident road_closure flooding other].freeze

  validates :location, presence: true
  validates :incident_type, presence: true, inclusion: { in: INCIDENT_TYPES }
  validates :description, presence: true

  scope :recent, -> { order(created_at: :desc).limit(20) }
end
