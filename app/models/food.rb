class Food
  include Mongoid::Document
  include Mongoid::Timestamps

  field :name, type: String
  field :category, type: String

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end


