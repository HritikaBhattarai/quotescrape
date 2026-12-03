# extract quote data from the websitei.e. scrape.rb connects the website html with the quote class

require 'nokogiri' # read and extract information from HTML it helps find elements containingthe qote, suthor, and tags
require_relative 'quote' # Loads the Quote class from quote.rb

# Defines the Scrape class
class Scrape

  # Method that scrapes the currently displayed browser page
  def scrape_page(driver)

    # Gets the HTML source of the currently open browser page
    html = driver.page_source

    # Converts the HTML into a document that Nokogiri can search
    document = Nokogiri::HTML(html)

    # Creates an empty array to store Quote objects
    quotes = []

    # Finds every element containing an individual quote
    document.css('.quote').each do |quote|

      # Extracts the quote text
      text = quote.css('.text').text

      # Extracts the author's name
      author = quote.css('.author').text

      # Extracts all tags and stores them in an array
      tags = quote.css('.tag').map(&:text)

      # Creates a Quote object using the extracted information
      quote_object = Quote.new(text, author, tags)

      # Adds the Quote object to the quotes array
      quotes << quote_object

    end # Ends the loop

    # Returns all Quote objects from the current page
    return quotes

  end # Ends the scrape_page method

end # Ends the Scrape class
