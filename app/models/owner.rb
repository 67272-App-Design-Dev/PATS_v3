require 'helpers/activeable'

class Owner < ApplicationRecord
  include Activeable::InstanceMethods
  extend Activeable::ClassMethods

  attr_accessor :username, :password, :password_confirmation

  # Search
  include PgSearch
  pg_search_scope :search_name, :against => [:last_name, :first_name], :using => [:dmetaphone]
    
  # Relationships
  # -----------------------------
  has_many :pets # :dependent => :destroy  (:nullify option will break link, but leaves orphan records)
  has_many :visits, through: :pets
  # has_many :notes, as: :notable
  belongs_to :user
  accepts_nested_attributes_for :user, reject_if: ->(user) { user[:username].blank? }, allow_destroy: true
  
  
  # Scopes
  # -----------------------------
  # scopes for activeable already added in...
  # list owners in alphabetical order
  scope :alphabetical, -> { order('last_name, first_name') }
  # search for all the owners in the system by either first or last name
  scope :search, ->(term) { where('first_name LIKE ? OR last_name LIKE ?', "#{term}%", "#{term}%") }

  # Misc Constants
  # -----------------------------
  # This is a local vet shop, but it is possible to have people coming from WV and OH as well
  # Set up a states array to make select menu easier later
  STATES_LIST = [['Ohio', 'OH'],['Pennsylvania', 'PA'],['West Virginia', 'WV']]
  # Here is a complete states list if you want to expand the menu options...
  # STATES_LIST = [['Alabama', 'AL'],['Alaska', 'AK'],['Arizona', 'AZ'],['Arkansas', 'AR'],['California', 'CA'],['Colorado', 'CO'],['Connectict', 'CT'],['Delaware', 'DE'],['District of Columbia ', 'DC'],['Florida', 'FL'],['Georgia', 'GA'],['Hawaii', 'HI'],['Idaho', 'ID'],['Illinois', 'IL'],['Indiana', 'IN'],['Iowa', 'IA'],['Kansas', 'KS'],['Kentucky', 'KY'],['Louisiana', 'LA'],['Maine', 'ME'],['Maryland', 'MD'],['Massachusetts', 'MA'],['Michigan', 'MI'],['Minnesota', 'MN'],['Mississippi', 'MS'],['Missouri', 'MO'],['Montana', 'MT'],['Nebraska', 'NE'],['Nevada', 'NV'],['New Hampshire', 'NH'],['New Jersey', 'NJ'],['New Mexico', 'NM'],['New York', 'NY'],['North Carolina','NC'],['North Dakota', 'ND'],['Ohio', 'OH'],['Oklahoma', 'OK'],['Oregon', 'OR'],['Pennsylvania', 'PA'],['Rhode Island', 'RI'],['South Carolina', 'SC'],['South Dakota', 'SD'],['Tennessee', 'TN'],['Texas', 'TX'],['Utah', 'UT'],['Vermont', 'VT'],['Virginia', 'VA'],['Washington', 'WA'],['West Virginia', 'WV'],['Wisconsin ', 'WI'],['Wyoming', 'WY']]
  
  
  # Validations
  # -----------------------------
  # make sure required fields are present
  validates_presence_of :first_name, :last_name, :email, :phone
  # if zip included, it must be 5 digits only
  validates_format_of :zip, with: /\A\d{5}\z/, message: "should be five digits long", allow_blank: true
  # phone can have dashes, spaces, dots and parens, but must be 10 digits
  validates_format_of :phone, with: /\A(\d{10}|\(?\d{3}\)?[-. ]\d{3}[-.]\d{4})\z/, message: "should be 10 digits (area code needed) and delimited with dashes only"
  # email format (other regex for email exist; doesn't allow .museum, .aero, etc.)
  # Not allowing for .uk, .ca, etc. because this is a Pittsburgh business and customers not likely to be out-of-country
  validates_format_of :email, with: /\A[\w]([^@\s,;]+)@(([\w-]+\.)+(com|edu|org|net|gov|mil|biz|info))\z/i, message: "is not a valid format"
  # if state is given, must be one of the choices given (no hacking this field)
  validates_inclusion_of :state, in: %w[PA OH WV], message: "is not an option", allow_blank: true
  # if not limited to the three states, it might be better (but slightly slower) to write:
  # validates_inclusion_of :state, in: STATES_LIST.map {|key, value| value}, message: "is not an option", allow_blank: true
  

  # Other methods
  # -------------
  # a method to get owner name in last, first format
  def name
    last_name + ", " + first_name
  end
  
  # a method to get owner name in last, first format
  def proper_name
    first_name + " " + last_name
  end

  # Delegates
  delegate :username, to: :user, allow_nil: true
  
  # Callbacks
  # create a callback that will strip non-digits before saving to db
  before_save :reformat_phone

  # convert destroy call to make inactive
  after_rollback :deactive_owner_user_and_pets

  # a final callback to reactivate user account if owner is made active
  before_update do
    if self.active && !self.user.active
      self.user.make_active
    end
  end

  def deactive_owner_user_and_pets
    self.pets.each{ |pet| pet.make_inactive }
    self.user.make_inactive
    self.make_inactive
  end
  
   private
     # We need to strip non-digits before saving to db
     def reformat_phone
       phone = self.phone.to_s  # change to string in case input as all numbers 
       phone.gsub!(/[^0-9]/,"") # strip all non-digits
       self.phone = phone       # reset self.phone to new string
     end

end
