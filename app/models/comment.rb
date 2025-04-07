class Comment < ApplicationRecord
  include Visible

  belongs_to :article

  validates :commenter, presence: true, length: { minimum: 3 }
  validates :body, presence: true, length: { minimum: 5 }
  validates :status, inclusion: { in: Visible::VALID_STATUSES }
end
