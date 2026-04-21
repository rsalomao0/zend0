class TicketsController < ApplicationController
  def index
    @tickets = Ticket.includes(:user, :assignee, :tags)
                 .left_joins(:comments)
                 .select('tickets.*, COUNT(comments.id) as comments_count')
                 .group('tickets.id')
                 .open
                 .recent
                 .limit(50)
    # @tickets = Ticket.includes(:user, :assignee, :tags)
    #                  .left_joins(:comments)
    #                  .select('tickets.*, COUNT(comments.id) AS comments_count')
    #                  .group('tickets.id')
    #                  .open.recent.limit(50)
  end
end