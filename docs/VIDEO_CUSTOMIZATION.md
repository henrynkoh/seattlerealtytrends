# Video Template Customization Guide

This guide explains how to customize your YouTube Shorts templates for maximum engagement.

## Table of Contents
1. [Video Structure](#video-structure)
2. [Visual Elements](#visual-elements)
3. [Audio Configuration](#audio-configuration)
4. [Text Overlays](#text-overlays)
5. [Charts and Graphics](#charts-and-graphics)

## Video Structure
Each video consists of four main segments:
1. Introduction (0-5s)
2. Property Overview (5-15s)
3. Investment Analysis (15-25s)
4. Call to Action (25-30s)

### Customizing Segments
```python
# In app/services/video_producer.rb

def generate_video(video, script)
  segments = [
    create_intro_segment(video),
    create_overview_segment(video),
    create_analysis_segment(video),
    create_cta_segment(video)
  ]
  
  combine_segments(segments)
end
```

## Visual Elements
### Stock Video Selection
```ruby
def download_stock_video
  # Customize search parameters
  response = HTTParty.get(
    'https://api.pexels.com/videos/search',
    query: {
      query: 'luxury real estate', # Customize search term
      orientation: 'portrait',
      size: 'large',
      per_page: 1
    },
    headers: { 'Authorization' => ENV['PEXELS_API_KEY'] }
  )
  video_url = response['videos'].first['video_files'].first['link']
  system("curl -o tmp/stock_video.mp4 '#{video_url}'")
end
```

## Audio Configuration
### Text-to-Speech Settings
```ruby
def generate_audio(script)
  # Customize voice and language
  system("gtts-cli '#{script}' --lang en --tld com --slow false --output tmp/audio.mp3")
end

def add_background_music
  # Add background music
  system("ffmpeg -i tmp/audio.mp3 -i assets/background.mp3 -filter_complex '[0:a][1:a]amerge=inputs=2[a]' -map '[a]' tmp/final_audio.mp3")
end
```

## Text Overlays
### Styling Text Elements
```python
def create_text_overlay(text, style='default'):
  styles = {
    'default': {
      'fontsize': 50,
      'color': 'white',
      'font': 'Montserrat-Bold'
    },
    'highlight': {
      'fontsize': 70,
      'color': '#FFD700',
      'font': 'Montserrat-ExtraBold'
    },
    'metrics': {
      'fontsize': 45,
      'color': '#90EE90',
      'font': 'Montserrat-Medium'
    }
  }
  
  return TextClip(
    text,
    fontsize=styles[style]['fontsize'],
    color=styles[style]['color'],
    font=styles[style]['font'],
    size=(1080, 1920),
    method='caption'
  )
```

## Charts and Graphics
### Investment Metrics Visualization
```python
def create_metrics_chart(listing):
  # Create custom chart using matplotlib
  import matplotlib.pyplot as plt
  
  # Set style
  plt.style.use('dark_background')
  
  # Create figure
  fig, ax = plt.subplots(figsize=(10, 6))
  
  # Plot metrics
  metrics = [
    ('ROI', listing.roi),
    ('Cash Flow', listing.cash_flow),
    ('Appreciation', 3.8)
  ]
  
  x, y = zip(*metrics)
  ax.bar(x, y, color=['#4CAF50', '#2196F3', '#FFC107'])
  
  # Save chart
  plt.savefig('tmp/metrics.png', transparent=True)
  return ImageClip('tmp/metrics.png')
```

## Example Customization
Here's a complete example of a customized video template:

```python
def generate_custom_video(video, script):
  # Load assets
  background = VideoFileClip("tmp/stock_video.mp4").subclip(0, 30)
  audio = AudioFileClip("tmp/audio.mp3")
  
  # Create text overlays
  title = create_text_overlay(
    f"Seattle Investment Alert: {video.listing.neighborhood}",
    style='highlight'
  ).set_duration(5)
  
  metrics = create_text_overlay(
    f"ROI: {video.listing.roi}%\nCash Flow: ${video.listing.cash_flow}",
    style='metrics'
  ).set_duration(10)
  
  # Create chart
  chart = create_metrics_chart(video.listing)
  
  # Combine elements
  final = CompositeVideoClip([
    background,
    title.set_pos('center'),
    metrics.set_pos(('center', 200)),
    chart.set_pos(('center', 400))
  ]).set_audio(audio)
  
  # Export
  final.write_videofile(
    f"public/videos/{video.id}_final.mp4",
    fps=24,
    codec='libx264',
    audio_codec='aac'
  )
```

## Best Practices
1. Visual Consistency:
   - Use consistent fonts and colors
   - Maintain brand identity
   - Keep text readable

2. Audio Quality:
   - Balance voice and music levels
   - Use clear, professional voiceovers
   - Keep background music subtle

3. Performance:
   - Optimize video resolution
   - Cache frequently used elements
   - Clean up temporary files

4. Engagement:
   - Keep text concise
   - Use animation for emphasis
   - Highlight key metrics

## Testing Changes
Before deploying customizations:
1. Test with sample data
2. Check mobile rendering
3. Verify audio sync
4. Measure rendering time
5. Review file sizes 