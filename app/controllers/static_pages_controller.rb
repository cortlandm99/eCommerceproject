class StaticPagesController < ApplicationController
  def about
  end

  def contact
  end

  def show
    @static_page = StaticPage.find_by(title: params[:title])
    if @static_page
      render :show
    else
      render plain: "Page not found", status: 404
    end
  end
end
