class LinksController < ApplicationController
  def index
    fave_ids = LinkFave.distinct.pluck(:link_id)
    @links = Link.where.not(id: fave_ids).order(created_at: :desc)
    @favorites = Link.where(id: fave_ids).order(created_at: :desc)
    @link = Link.new
  end

  def create
    @link = Link.new(link_params)
    if @link.save
      redirect_to root_path, notice: "Link added"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    link = Link.find(params[:id])
    if link.update(link_params)
      redirect_to root_path, notice: "Updated"
    else
      redirect_to root_path, alert: link.errors.full_messages.to_sentence
    end
  end

  def destroy
    link = Link.find(params[:id]).destroy
    redirect_to root_path, notice: "Deleted"
  end

  def favorite
    link = Link.find(params[:id])
    link.link_faves.create!
    redirect_to root_path, notice: "Favorited"
  end

  def unfavorite
    link = Link.find(params[:id])
    link.link_faves.destroy_all
    redirect_to root_path, notice: "Unfavorited"
  end

  private

  def link_params
    params.expect(link: [:title, :url, :description])
  end
end
