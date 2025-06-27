class AnalyzeListingsJob < ApplicationJob
  queue_as :default

  def perform(listing_id)
    listing = Listing.find(listing_id)
    InvestmentAnalyzer.new.analyze(listing)
    GenerateScriptJob.perform_later(listing.id)
  end
end 