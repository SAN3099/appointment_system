class Record <ApplicationRecord
  belongs_to :recordable, polymorphic: true
  belongs_to :user
  has_one_attached :file

end