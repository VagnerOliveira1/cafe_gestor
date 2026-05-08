class DashboardController < ApplicationController
  def index
    @summary = Dashboard::SummaryQuery.new(
      user: current_user
    ).call
  end
end
