class GenerateScriptJob < ApplicationJob
  queue_as :default

  def perform(listing_id)
    listing = Listing.find(listing_id)
    video = ScriptGenerator.new.generate(listing)
    ProduceVideoJob.perform_later(video.id)
  end
end 