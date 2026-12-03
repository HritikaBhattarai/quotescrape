# creates objects to hold quote information

# defines the Quote class to represent one quote 
class Quote# in this class it provides every quote object should contain

  #attr_reader allows other files to read these three attributes
  attr_reader :text, :author, :tags
# in the class, information is stored using instance variables and to access the information from another file i.e. main.rb we use attr_reader
#which automaticaly creates methods that helps us to read the values of the instance 

  #Constructor runs automatically when a Quote object is created. Constructor is a special method that ruby
  #automatically executes when we create an obj using .new
  #in scrape.rb we have quote_object and if the scrapper var contains tags,authors, tags along with their data then ruby encounters
  #Quote.new(text, author, tags)which creates a new quote and calls automatically

  def initialize(text, author, tags)
    @text = text       # Stores the quote text
    @author = author   # Stores the authors name
    @tags = tags       # Stores the quotes tags
  end

end # Ends the Quote class

# .new creates a new object of the Quote class and passes the supplied arguments
# to the initialize method, which stores those values in instance variables.

# Class: Defines the structure of a Quote object.
# .new: Creates a new object and passes data to initialize.
# initialize: Assigns the received data to instance variables.
# attr_reader: Allows other files to read those instance variables.