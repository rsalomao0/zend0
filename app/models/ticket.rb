class Ticket < ApplicationRecord
  belongs_to :user
  belongs_to :assignee, class_name: 'User', optional: true
  has_many :comments, dependent: :destroy, counter_cache: true
  has_many :ticket_tags, dependent: :destroy
  has_many :tags, through: :ticket_tags

  scope :open, -> { where(status: 'open') }
  scope :recent, -> { order(created_at: :desc) }

  validates :subject, presence: true
end