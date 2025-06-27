# Seattle Realty Trends - Comprehensive User Manual

## Table of Contents
1. [Introduction](#introduction)
2. [System Architecture](#system-architecture)
3. [Installation & Setup](#installation-setup)
4. [Configuration Details](#configuration-details)
5. [Dashboard Operations](#dashboard-operations)
6. [Video Production Pipeline](#video-production-pipeline)
7. [Investment Analysis](#investment-analysis)
8. [Content Management](#content-management)
9. [API Integration](#api-integration)
10. [Troubleshooting Guide](#troubleshooting-guide)
11. [Security Best Practices](#security-best-practices)
12. [Performance Optimization](#performance-optimization)
13. [Maintenance & Updates](#maintenance-updates)
14. [Backup & Recovery](#backup-recovery)
15. [Scaling Guidelines](#scaling-guidelines)

## Introduction
### Overview
Seattle Realty Trends is an enterprise-grade automation system for generating daily YouTube Shorts focused on Seattle real estate investment opportunities. The system combines NWMLS data analysis, investment metrics calculation, and automated video production.

### Key Features
- Automated NWMLS listing crawling
- Advanced investment metric calculations
- AI-powered video script generation
- Automated video production and publishing
- Multi-language support (English/Korean)
- Real-time market analysis
- Investment opportunity scoring

### Target Users
- Real Estate Brokers
- Investment Analysts
- Property Managers
- Marketing Teams
- Content Creators

## System Architecture
### Component Overview
1. Data Collection Layer
   - NWMLS API Integration
   - Redfin Data Crawler
   - Market Statistics Aggregator
   - Historical Data Repository

2. Analysis Engine
   - Investment Calculator
   - Market Trend Analyzer
   - Risk Assessment Module
   - Opportunity Scorer

3. Content Generation
   - Script Generator
   - Video Producer
   - Thumbnail Creator
   - Asset Manager

4. Distribution System
   - YouTube Publisher
   - Social Media Distributor
   - Newsletter Manager
   - Analytics Tracker

### Technology Stack
- Backend: Ruby on Rails 7.1.3
- Database: SQLite3
- Job Processing: Sidekiq
- Video Processing: MoviePy
- Text-to-Speech: gTTS
- APIs: YouTube, NWMLS, Redfin, Pexels

## Installation & Setup
### Prerequisites
#### System Requirements
- CPU: 4+ cores recommended
- RAM: 8GB minimum, 16GB recommended
- Storage: 100GB+ SSD recommended
- Network: 50Mbps+ upload speed
- OS: macOS 12+, Ubuntu 20.04+, or Windows 10/11

#### Software Dependencies
```bash
# Core Dependencies
ruby 3.2.2
python 3.8+
redis-server
ffmpeg
imagemagick

# Python Packages
moviepy
gTTS
matplotlib
numpy
pandas

# Ruby Gems
rails 7.1.3
sidekiq
nokogiri
httparty
google-apis-youtube_v3
```

### Detailed Installation Steps
1. System Preparation
```bash
# macOS
brew install ruby python redis ffmpeg imagemagick

# Ubuntu
sudo apt-get update
sudo apt-get install ruby python3 redis-server ffmpeg imagemagick
```

2. Application Setup
```bash
# Clone repository
git clone https://github.com/yourusername/seattlerealtytrends.git
cd seattlerealtytrends

# Install dependencies
bundle install
pip3 install -r requirements.txt

# Initialize database
rails db:create db:migrate db:seed

# Create necessary directories
mkdir -p public/{videos,thumbnails} tmp/{cache,pids,sockets}
```

3. API Configuration
```bash
# Create configuration files
cp config/database.yml.example config/database.yml
cp .env.example .env

# Edit .env with your API keys
PEXELS_API_KEY=your_key
GOOGLE_CREDENTIALS=your_credentials
REDFIN_API_KEY=your_key
NWMLS_USERNAME=your_username
NWMLS_PASSWORD=your_password
```

## Configuration Details
### Environment Variables
```bash
# Application Settings
RAILS_ENV=development
PORT=3000
WEB_CONCURRENCY=2
MAX_THREADS=5

# API Credentials
PEXELS_API_KEY=xxx
GOOGLE_CREDENTIALS=xxx
REDFIN_API_KEY=xxx
NWMLS_CREDENTIALS=xxx

# Database Configuration
DATABASE_URL=sqlite3:db/development.sqlite3
REDIS_URL=redis://localhost:6379/1

# Video Settings
VIDEO_QUALITY=1080p
AUDIO_QUALITY=192k
MAX_VIDEO_LENGTH=30
```

### Sidekiq Configuration
```yaml
# config/sidekiq.yml
:concurrency: 5
:timeout: 30
:max_retries: 3

:queues:
  - critical
  - default
  - low

:schedule:
  crawl_listings_job:
    cron: '0 6 * * *'
    class: CrawlListingsJob
    queue: critical

  cleanup_old_videos_job:
    cron: '0 0 * * *'
    class: CleanupOldVideosJob
    queue: low
```

## Dashboard Operations
### Main Features
1. Listing Management:
   - View recent listings
   - Monitor investment metrics
   - Track listing status

2. Video Production:
   - Approve pending videos
   - Monitor production status
   - View YouTube links

3. System Monitoring:
   - Check job status
   - View error logs
   - Monitor performance

### Common Tasks
1. Trigger Manual Crawl:
   - Click "Trigger Listing Crawl"
   - Wait for completion
   - Check results in listing table

2. Approve Videos:
   - Review pending videos
   - Click "Approve" button
   - Monitor production progress

3. View Analytics:
   - Check YouTube performance
   - Monitor ROI calculations
   - Track viewer engagement

## Video Production Pipeline
### Key Components
1. Script Generation
2. Video Production
3. Thumbnail Creation
4. Asset Management

### Workflow
1. Script Generation:
   - Input: NWMLS data
   - Output: Investment analysis

2. Video Production:
   - Input: Investment analysis
   - Output: Video content

3. Thumbnail Creation:
   - Input: Video content
   - Output: Thumbnail image

4. Asset Management:
   - Input: Video content and assets
   - Output: Storage and distribution

## Investment Analysis
### Key Metrics
1. ROI Calculation
2. Market Trend Analysis
3. Risk Assessment

### Analysis Process
1. Data Collection
2. Metric Calculation
3. Analysis
4. Opportunity Scoring

## Content Management
### Key Features
1. Script Management
2. Video Management
3. Asset Management

### Common Tasks
1. Create New Script
2. Edit Existing Script
3. Manage Video Assets

## API Integration
### Key APIs
1. YouTube
2. NWMLS
3. Redfin
4. Pexels

### Integration Process
1. Data Collection
2. API Integration
3. Data Processing
4. Content Generation

## Troubleshooting Guide
### Common Issues
1. Video Production Fails:
   - Check Python dependencies
   - Verify Pexels API key
   - Check disk space

2. YouTube Upload Fails:
   - Verify Google credentials
   - Check quota limits
   - Confirm network connection

3. Listing Crawl Issues:
   - Verify NWMLS credentials
   - Check API rate limits
   - Monitor error logs

## Security Best Practices
1. Data Encryption
2. API Authentication
3. User Authentication
4. Regular Security Audits

## Performance Optimization
1. Clean old videos
2. Archive old listings
3. Monitor Redis memory

## Maintenance & Updates
### Key Tasks
1. Regular Updates
2. Bug Fixes
3. Feature Enhancements

### Versioning
1. Major
2. Minor
3. Patch

## Backup & Recovery
### Key Components
1. Full Backup
2. Incremental Backup
3. Restore Process

### Backup Frequency
1. Daily
2. Weekly
3. Monthly

## Scaling Guidelines
### Key Considerations
1. Resource Allocation
2. Load Balancing
3. Database Scaling

### Scaling Process
1. Identify Load
2. Scale Resources
3. Monitor Performance

4. [Best Practices](#best-practices)

## Best Practices
1. Content Quality:
   - Review scripts before approval
   - Monitor engagement metrics
   - Adjust ROI calculations

2. System Maintenance:
   - Regular log rotation
   - Database backups
   - API quota monitoring

3. Performance Optimization:
   - Clean old videos
   - Archive old listings
   - Monitor Redis memory 