require 'faker'

puts "Cleaning database..."
TicketTag.destroy_all
Comment.destroy_all
Ticket.destroy_all
Tag.destroy_all
User.destroy_all

puts "Creating users..."
users = 20.times.map do
  User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.email
  )
end

puts "Creating tags..."
tags = ['Bug', 'Feature', 'Question', 'Urgent', 'Low Priority',
        'Backend', 'Frontend', 'Database', 'UI/UX', 'Documentation'].map do |tag_name|
  Tag.create!(name: tag_name)
end

puts "Creating tickets..."
statuses = ['open', 'closed', 'pending']

100.times do
  ticket = Ticket.create!(
    subject: Faker::Lorem.sentence(word_count: 5),
    status: statuses.sample,
    user: users.sample,
    assignee: [users.sample, nil].sample  # Some tickets unassigned
  )

  # Add 2-5 comments per ticket
  rand(2..5).times do
    Comment.create!(
      body: Faker::Lorem.paragraph,
      ticket: ticket,
      user: users.sample
    )
  end

  # Add 1-3 tags per ticket
  ticket.tags << tags.sample(rand(1..3))
end

puts "Seed completed!"
puts "Created:"
puts "  - #{User.count} users"
puts "  - #{Ticket.count} tickets"
puts "  - #{Comment.count} comments"
puts "  - #{Tag.count} tags"