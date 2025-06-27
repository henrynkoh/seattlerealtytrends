require 'nokogiri'
require 'httparty'

class ListingCrawler
  def crawl
    listings = crawl_redfin
    listings.each do |listing|
      Listing.create!(
        listing_id: listing[:listing_id],
        address: listing[:address],
        price: listing[:price],
        beds: listing[:beds],
        baths: listing[:baths],
        neighborhood: listing[:neighborhood],
        days_on_market: listing[:days_on_market],
        source_url: listing[:source_url]
      ) unless Listing.exists?(listing_id: listing[:listing_id])
    end
  rescue StandardError => e
    Rails.logger.error("Listing crawling failed: #{e.message}")
  end

  private

  def crawl_redfin
    # TODO: Implement actual Redfin API integration with NWMLS credentials
    # For now, return sample data
    [
      {
        listing_id: "NWMLS#{rand(1000..9999)}",
        address: '123 Main St, Seattle, WA',
        price: 500000,
        beds: 2,
        baths: 1,
        neighborhood: 'Capitol Hill',
        days_on_market: 10,
        source_url: 'https://redfin.com/listing/123'
      }
    ]
  end
end 