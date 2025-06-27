require 'google/apis/youtube_v3'

class YouTubeUploader
  def upload(video)
    youtube = Google::Apis::YoutubeV3::YouTubeService.new
    youtube.client_options.application_name = 'SeattleRealtyTrends'
    youtube.authorization = Google::Auth::ServiceAccountCredentials.make_creds(
      json_key_io: StringIO.new(ENV['GOOGLE_CREDENTIALS']),
      scope: 'https://www.googleapis.com/auth/youtube.upload'
    )

    video_object = Google::Apis::YoutubeV3::Video.new(
      snippet: video_snippet(video),
      status: video_status
    )

    result = youtube.insert_video(
      'snippet,status',
      video_object,
      upload_source: video.video_path
    )

    video.update!(youtube_id: result.id, status: 'uploaded')
  rescue StandardError => e
    video.update!(status: 'failed')
    Rails.logger.error("YouTube upload failed: #{e.message}")
  end

  private

  def video_snippet(video)
    listing = video.listing
    Google::Apis::YoutubeV3::VideoSnippet.new(
      title: "#{listing.neighborhood} $#{listing.price/1000}K Investment Analysis #shorts",
      description: generate_description(listing),
      tags: ['Seattle Real Estate', 'Investment', 'NWMLS', 'Shorts'],
      category_id: '27' # Education
    )
  end

  def video_status
    Google::Apis::YoutubeV3::VideoStatus.new(
      privacy_status: 'public',
      self_declared_made_for_kids: false
    )
  end

  def generate_description(listing)
    <<~DESCRIPTION
      Daily Seattle real estate investment analysis!
      
      Property Details:
      - Location: #{listing.neighborhood}
      - Price: $#{listing.price/1000}K
      - ROI: #{listing.roi}%
      - Monthly Cash Flow: $#{listing.cash_flow}
      
      Source: #{listing.source_url}
      
      Subscribe: youtube.com/@SeattleRealtyTrends
      
      *For informational purposes only. Consult a professional for investment decisions.
    DESCRIPTION
  end
end 