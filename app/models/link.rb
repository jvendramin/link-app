class Link < ApplicationRecord
  has_many :link_faves, class_name:"LinkFave", dependent: :destroy
end
