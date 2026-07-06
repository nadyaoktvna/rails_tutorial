class Micropost < ApplicationRecord
  belongs_to :user
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_one_attached :image do |attachable|
    attachable.variant :display, resize_to_limit: [500, 500]
  end

  default_scope -> { order(created_at: :desc) }

  validates :user_id, presence: true
  validates :content, presence: true, length: { maximum: 280 }
  validate :image_validation

  private

  def image_validation
    return unless image.attached?

    # Cek Tipe File
    unless image.content_type.in?(%w[image/jpeg image/png image/gif])
      errors.add(:image, "must be a valid image format (JPG, PNG, or GIF)")
    end

    # Cek Ukuran (5MB)
    if image.byte_size > 5.megabytes
      errors.add(:image, "should be less than 5MB")
    end
  end
end
