class User < ApplicationRecord
  has_many :tickets
  has_many :assigned_tickets, class_name: 'Ticket', foreign_key: 'assignee_id'
  has_many :comments

  validates :name, :email, presence: true
end