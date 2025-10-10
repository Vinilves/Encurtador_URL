class Link < ApplicationRecord
  belongs_to :user
  
  validates :url, presence: true
  validates :short_code, uniqueness: true
  validates :user_id, presence: true

  before_create :generate_short_code

  private

  def generate_short_code
    return if self.short_code.present?
    self.short_code = SecureRandom.urlsafe_base64(6)
    while Link.exists?(short_code: self.short_code)
      self.short_code = SecureRandom.urlsafe_base64(6)
    end
  end

  def normalize_url
    return if url.blank?

    unless url.starts_with?("http://") || url.starts_with?("https://")
      self.url = "http://#{url}"
    end
  end

end

