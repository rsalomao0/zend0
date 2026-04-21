require 'rails_helper'

RSpec.describe TicketsController, type: :controller do
  render_views

  describe 'GET #index' do
    let!(:users) { create_list(:user, 10) }
    let!(:tags) { create_list(:tag, 5) }

    before do
      # Create 20 tickets with various associations
      20.times do
        ticket = create(:ticket,
                        user: users.sample,
                        assignee: [users.sample, nil].sample)

        # Add 2-4 comments
        create_list(:comment, rand(2..4), ticket: ticket, user: users.sample)

        # Add 1-3 tags
        ticket.tags << tags.sample(rand(1..3))
      end
    end

    context 'with eager loading' do
      it 'optimizes queries and avoids N+1' do
        queries = count_queries do
          get :index
        end
        expect(queries).to be < 10
      end
    end
  end
end
