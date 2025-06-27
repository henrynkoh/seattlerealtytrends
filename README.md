# Seattle Realty Trends

Automated YouTube Shorts generator for Seattle real estate investment analysis. This project crawls NWMLS listings, analyzes investment metrics (ROI, cash flow, break-even point), and produces daily 30-second Shorts with investment insights.

## Features

- Daily NWMLS listing crawling (via Redfin API)
- Investment analysis (rental yield, ROI, cash flow, BEP)
- Automated video production with MoviePy
- YouTube Shorts upload automation
- Web dashboard for monitoring and approval
- Scheduled background jobs with Sidekiq

## Requirements

- Ruby 3.2.2
- Rails 7.1.3
- Python 3.x (for MoviePy)
- SQLite3
- Redis (for Sidekiq)
- Google Cloud Console account (for YouTube API)
- Pexels API key (for stock videos)
- NWMLS/Redfin API access (broker credentials)

## Installation

1. Clone the repository:
```bash
git clone git@github.com:henrynkoh/seattlerealtytrends.git
cd seattlerealtytrends
```

2. Install dependencies:
```bash
bundle install
pip install moviepy gTTS requests
```

3. Set up environment variables in `.env`:
```bash
PEXELS_API_KEY=your_pexels_api_key
GOOGLE_CREDENTIALS=your_google_service_account_json
REDFIN_API_KEY=your_redfin_api_key
```

4. Set up the database:
```bash
rails db:create db:migrate
```

5. Start the servers:
```bash
# In separate terminals:
rails server
bundle exec sidekiq -C config/sidekiq.yml
```

## Usage

1. Visit `http://localhost:3000` for the dashboard
2. Monitor Sidekiq at `http://localhost:3000/sidekiq`
3. Listings are crawled daily at 6 AM
4. Videos can be approved manually or set to auto-approve

## Directory Structure

```
app/
├── services/           # Core business logic
│   ├── listing_crawler.rb
│   ├── investment_analyzer.rb
│   ├── script_generator.rb
│   ├── video_producer.rb
│   └── youtube_uploader.rb
├── jobs/              # Background jobs
│   ├── crawl_listings_job.rb
│   ├── analyze_listings_job.rb
│   ├── generate_script_job.rb
│   ├── produce_video_job.rb
│   └── upload_video_job.rb
├── models/            # Database models
│   ├── listing.rb
│   └── video.rb
└── views/             # Dashboard UI
    └── dashboard/
        └── index.html.erb
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE.md file for details.

## Disclaimer

This tool is for informational purposes only. Always consult a professional for investment decisions.
