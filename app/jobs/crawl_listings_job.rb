class CrawlListingsJob < ApplicationJob
  queue_as :default

  def perform
    ListingCrawler.new.crawl
  end
end 