class Post < ApplicationRecord
  has_many_attached :images

  validates :title, presence: true, length: { maximum: 255 }
  validates :content, presence: true

  default_scope { order(created_at: :desc) }
end
