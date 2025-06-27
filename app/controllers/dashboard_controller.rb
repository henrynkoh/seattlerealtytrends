class DashboardController < ApplicationController
  def index
    @listings = Listing.order(created_at: :desc).limit(10)
    @videos = Video.order(created_at: :desc).limit(10)
  end

  def approve_video
    video = Video.find(params[:id])
    video.update!(status: 'approved')
    ProduceVideoJob.perform_later(video.id)
    redirect_to root_path, notice: 'Video approved for production.'
  end

  def trigger_crawl
    CrawlListingsJob.perform_later
    redirect_to root_path, notice: 'Listing crawl initiated.'
  end
end 