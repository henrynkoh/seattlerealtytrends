require 'httparty'

class VideoProducer
  def produce(video)
    script = video.script
    listing = video.listing

    # Generate TTS audio
    generate_audio(script)

    # Download stock video
    download_stock_video

    # Generate video with MoviePy
    generate_video(video, script)

    # Update video record
    video.update!(
      video_path: "public/videos/#{video.id}_final.mp4",
      thumbnail_path: "public/thumbnails/#{video.id}_thumb.png",
      status: 'produced'
    )
  rescue StandardError => e
    video.update!(status: 'failed')
    Rails.logger.error("Video production failed: #{e.message}")
  end

  private

  def generate_audio(script)
    system("gtts-cli '#{script}' --lang en --output tmp/audio.mp3")
  end

  def download_stock_video
    response = HTTParty.get(
      'https://api.pexels.com/videos/search?query=real+estate&per_page=1',
      headers: { 'Authorization' => ENV['PEXELS_API_KEY'] }
    )
    video_url = response['videos'].first['video_files'].first['link']
    system("curl -o tmp/stock_video.mp4 '#{video_url}'")
  end

  def generate_video(video, script)
    python_script = <<~PYTHON
      from moviepy.editor import VideoFileClip, TextClip, CompositeVideoClip, AudioFileClip
      from moviepy.editor import ColorClip
      
      # Load video and audio
      video = VideoFileClip("tmp/stock_video.mp4").subclip(0, 30)
      audio = AudioFileClip("tmp/audio.mp3")
      
      # Create text overlay
      text = TextClip(
          "#{script}",
          fontsize=50,
          color='white',
          size=(1080, 1920),
          method='caption'
      ).set_duration(30)
      
      # Create investment metrics chart
      chart = ColorClip(
          size=(1080, 300),
          color=(0, 0, 100)
      ).set_duration(10).set_position(('center', 100))
      
      # Combine elements
      final = CompositeVideoClip([
          video,
          text.set_pos('center'),
          chart.set_pos('bottom')
      ]).set_audio(audio)
      
      # Export video and thumbnail
      final.write_videofile(
          "public/videos/#{video.id}_final.mp4",
          fps=24,
          codec='libx264',
          audio_codec='aac'
      )
      video.save_frame(
          "public/thumbnails/#{video.id}_thumb.png",
          t=1
      )
    PYTHON
    
    File.write('tmp/generate_video.py', python_script)
    system('python tmp/generate_video.py')
  end
end 