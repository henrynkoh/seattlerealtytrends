class InvestmentAnalyzer
  def analyze(listing)
    rental_yield = calculate_rental_yield(listing.price)
    roi = calculate_roi(listing.price, rental_yield)
    cash_flow = calculate_cash_flow(listing.price, rental_yield)
    bep_offer_price = calculate_bep_offer(listing.price)
    
    listing.update!(
      rental_yield: rental_yield,
      roi: roi,
      cash_flow: cash_flow,
      bep_offer_price: bep_offer_price
    )
  rescue StandardError => e
    Rails.logger.error("Investment analysis failed: #{e.message}")
  end

  private

  def calculate_rental_yield(price)
    # Simplified: Assume 5% yield based on Seattle market
    (price * 0.05 / 12).round(2)
  end

  def calculate_roi(price, rental_yield)
    # Simplified: ROI = (Annual rent - costs) / investment
    ((rental_yield * 12 - price * 0.02) / price * 100).round(2)
  end

  def calculate_cash_flow(price, rental_yield)
    # Simplified: Cash flow = Monthly rent - mortgage/expenses
    # Using current mortgage rate of 6.95%
    monthly_mortgage = (price * 0.8 * 0.0695 / 12).round(2) # 80% LTV
    monthly_expenses = (price * 0.02 / 12).round(2) # 2% annual maintenance
    (rental_yield - monthly_mortgage - monthly_expenses).round(2)
  end

  def calculate_bep_offer(price)
    # Simplified: BEP offer = 95% of listing price for 5-year break-even
    (price * 0.95).to_i
  end
end 