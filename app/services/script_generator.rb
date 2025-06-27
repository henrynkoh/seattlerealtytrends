class ScriptGenerator
  def generate(listing)
    script = build_script(listing)
    listing.videos.create!(script: script, status: 'pending')
  rescue StandardError => e
    Rails.logger.error("Script generation failed: #{e.message}")
  end

  private

  def build_script(listing)
    <<~SCRIPT
      Today's Seattle investment opportunity in #{listing.neighborhood}!
      
      #{listing.beds} bed, #{listing.baths} bath home listed at $#{format_price(listing.price)}.
      
      Investment Analysis:
      - Monthly Rental Income: $#{listing.rental_yield.round}
      - ROI: #{listing.roi}%
      - Monthly Cash Flow: $#{listing.cash_flow}
      
      Break-even offer price: $#{format_price(listing.bep_offer_price)}
      
      Subscribe for daily Seattle real estate insights!
      *For informational purposes only. Consult a professional.
    SCRIPT
  end

  def format_price(price)
    price_k = price / 1000
    price_k.to_s + 'K'
  end
end 