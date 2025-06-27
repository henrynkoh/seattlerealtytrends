# Seattle Realty Trends - Quick Start Guide

## 5-Minute Setup
Get up and running with Seattle Realty Trends in just 5 minutes! Follow these streamlined steps to start generating real estate investment videos.

### Prerequisites Checklist
- [ ] Ruby 3.2.2 installed
- [ ] Python 3.8+ installed
- [ ] Redis server running
- [ ] FFmpeg installed
- [ ] ImageMagick installed
- [ ] NWMLS broker account
- [ ] YouTube channel
- [ ] Google Cloud Console account
- [ ] Pexels API account

### One-Command Installation
```bash
# macOS
curl -sSL https://raw.githubusercontent.com/yourusername/seattlerealtytrends/main/script/install.sh | bash

# Ubuntu
wget -qO- https://raw.githubusercontent.com/yourusername/seattlerealtytrends/main/script/install.sh | bash
```

### Manual Installation Steps
1. Clone & Setup
```bash
git clone https://github.com/yourusername/seattlerealtytrends.git
cd seattlerealtytrends
bundle install
pip3 install -r requirements.txt
```

2. Configure Environment
```bash
cp .env.example .env
# Edit .env with your API keys
```

3. Initialize Database
```bash
rails db:setup
```

4. Start Services
```bash
# Terminal 1: Rails server
rails server

# Terminal 2: Sidekiq worker
bundle exec sidekiq
```

## First Video Generation (10 Minutes)
Follow these steps to create your first investment analysis video:

### 1. Dashboard Setup (2 minutes)
1. Open browser to `http://localhost:3000`
2. Login with default credentials:
   - Username: `admin@example.com`
   - Password: `password123`
3. Change default password
4. Configure API settings:
   - YouTube credentials
   - NWMLS access
   - Pexels API key

### 2. Crawl Listings (2 minutes)
1. Navigate to "Listings" tab
2. Click "Start Crawl"
3. Wait for initial data collection
4. Review crawled listings

### 3. Generate Script (2 minutes)
1. Select promising listing
2. Click "Generate Script"
3. Review generated content
4. Make any desired edits

### 4. Produce Video (2 minutes)
1. Click "Start Production"
2. Monitor progress bar
3. Preview generated video
4. Approve or request changes

### 5. Publish Content (2 minutes)
1. Review video details
2. Set publishing schedule
3. Add custom tags
4. Click "Publish"

## Advanced Features (30 Minutes)

### Custom Video Templates (10 minutes)
1. Navigate to Templates
2. Clone existing template
3. Modify parameters:
   ```yaml
   video:
     duration: 30
     resolution: "1080p"
     fps: 30
     transitions:
       - type: "fade"
         duration: 0.5
   audio:
     format: "mp3"
     bitrate: "192k"
     background_music: true
   ```
4. Save and test

### Investment Analysis Rules (10 minutes)
1. Open Analysis Settings
2. Configure metrics:
   ```ruby
   # config/analysis_rules.rb
   METRICS = {
     cap_rate: {
       min: 0.05,
       target: 0.07,
       weight: 0.3
     },
     cash_on_cash: {
       min: 0.08,
       target: 0.12,
       weight: 0.3
     },
     price_to_rent: {
       max: 15,
       target: 12,
       weight: 0.2
     },
     neighborhood_growth: {
       min: 0.03,
       target: 0.05,
       weight: 0.2
     }
   }
   ```
3. Save and apply

### Automated Scheduling (10 minutes)
1. Configure Sidekiq schedule:
   ```yaml
   # config/sidekiq.yml
   :schedule:
     crawl_listings:
       cron: "0 6 * * *"  # 6 AM daily
       class: CrawlListingsJob
     
     analyze_investments:
       cron: "0 7 * * *"  # 7 AM daily
       class: AnalyzeListingsJob
     
     generate_videos:
       cron: "0 9 * * *"  # 9 AM daily
       class: GenerateVideosJob
   ```
2. Restart Sidekiq
3. Monitor job dashboard

## Troubleshooting Guide

### Common Issues

#### Video Generation Fails
```bash
# Check logs
tail -f log/production.log

# Check FFmpeg
ffmpeg -version

# Verify temp space
df -h /tmp
```

#### API Rate Limits
```ruby
# config/initializers/rate_limits.rb
RATE_LIMITS = {
  youtube: {
    daily: 10000,
    per_second: 3
  },
  nwmls: {
    daily: 5000,
    per_second: 2
  },
  pexels: {
    daily: 1000,
    per_second: 1
  }
}
```

#### Database Issues
```bash
# Reset database
rails db:reset

# Run migrations
rails db:migrate

# Seed sample data
rails db:seed
```

## Performance Tips

### Optimize Video Processing
1. Use RAM disk for temp files:
```bash
mkdir -p /tmp/ramdisk
mount -t tmpfs -o size=2G tmpfs /tmp/ramdisk
```

2. Configure worker threads:
```ruby
# config/puma.rb
workers ENV.fetch("WEB_CONCURRENCY") { 2 }
threads_count = ENV.fetch("RAILS_MAX_THREADS") { 5 }
threads threads_count, threads_count
```

### Cache Management
1. Enable caching:
```ruby
# config/environments/production.rb
config.cache_store = :redis_cache_store, {
  url: ENV['REDIS_URL'],
  expires_in: 1.day
}
```

2. Monitor cache size:
```bash
redis-cli info | grep used_memory_human
```

## Next Steps
1. Read the full [Manual](MANUAL.md)
2. Join our [Discord community](https://discord.gg/seattlerealtytrends)
3. Watch tutorial videos on our [YouTube channel](https://youtube.com/c/seattlerealtytrends)
4. Follow us on [Twitter](https://twitter.com/seattlerealty) for updates

Happy automating! 🎥 🏠 📈 