module ApplicationHelper
  def safe_youtube_music_url(song)
    url = song&.youtube_music_url.to_s.strip
    uri = URI.parse(url)
    return url if uri.is_a?(URI::HTTP) || uri.is_a?(URI::HTTPS)

    nil
  rescue URI::InvalidURIError
    nil
  end
end
