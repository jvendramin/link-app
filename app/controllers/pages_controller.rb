class PagesController < ApplicationController
  def home
    @links = Link.order(created_at: :desc)
  end
end
