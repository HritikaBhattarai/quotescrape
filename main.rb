# application starting point 

require 'selenium-webdriver' # Loads Selenium to control Chrome
require 'csv' # Loads CSV to save scraped information
require_relative 'scrape' # Loads the Scrape class from scrape.rb

# Defines a class responsible for saving quotes to CSV
class CsvExporter

  # Constructor runs when a CsvExporter object is created
  def initialize(filename)
    @filename = filename # Stores the CSV filename
  end

  # Method that appends new quotes to the existing CSV file
  def export(quotes)

    # Checks whether the CSV file already exists and contains data
    write_header = !File.exist?(@filename) || File.zero?(@filename)

    # Opens the CSV file in append mode so old data is preserved
    CSV.open(@filename, 'a') do |csv|

      # Writes the headings only when the file is new or empty
      csv << ['Quote', 'Author', 'Tags'] if write_header

      # Loops through every Quote object
      quotes.each do |quote|

        # Writes the quote information as a new CSV row
        csv << [quote.text, quote.author, quote.tags.join(', ')]

      end # Ends the quotes loop

    end # Closes the CSV file

    # Displays a message after the CSV has been updated
    puts "CSV updated successfully!"

  end # Ends the export method

end # Ends the CsvExporter class


# Creates an object of the Scrape class
scraper = Scrape.new

# Creates an object of the CsvExporter class
exporter = CsvExporter.new('quotes.csv')

# Opens a Chrome browser using Selenium
driver = Selenium::WebDriver.for(:chrome)

# Opens the first page of the Quotes website
driver.get('https://quotes.toscrape.com/page/1/')

# Waits until the first page has finished loading
wait = Selenium::WebDriver::Wait.new(timeout: 15)

# Checks that the browser page has completely loaded
wait.until { driver.execute_script('return document.readyState') == 'complete' }

# Scrapes the first page and receives an array of Quote objects
quotes = scraper.scrape_page(driver)

# Saves the first page's quotes into the CSV file
exporter.export(quotes)

# Displays the number of quotes scraped from the first page
puts "Scraped #{quotes.length} quotes from Page 1."

# Stores the URL of the first page
previous_url = driver.current_url

# Displays instructions for the user
puts "Click NEXT in Chrome to scrape the next page."

# Starts watching the browser for navigation
begin

  # Repeats continuously while the browser is open
  loop do

    # Checks the browser every second
    sleep 1

    # Gets the browser's current URL
    current_url = driver.current_url

    # Checks whether the user has navigated to another page
    if current_url != previous_url

      # Waits for the new page to finish loading
      wait.until { driver.execute_script('return document.readyState') == 'complete' }

      # Scrapes the newly opened page
      quotes = scraper.scrape_page(driver)

      # Appends the new page's quotes to the existing CSV
      exporter.export(quotes)

      # Displays the newly scraped page's URL and quote count
      puts "Scraped #{quotes.length} quotes from #{current_url}."

      # Updates the previous URL so the same page is not scraped again
      previous_url = current_url

      # Checks whether another Next link exists on the current page
      next_link = driver.find_elements(css: 'li.next a')

      # Stops monitoring if the website has no more pages
      if next_link.empty?
        puts "There are no more pages!"
        break
      end

      # Tells the user to click Next again
      puts "Click NEXT in Chrome for the following page."

    end # Ends the URL change condition

  end # Ends the monitoring loop

rescue Selenium::WebDriver::Error::NoSuchWindowError

  # Displays a message when the user closes the Chrome window
  puts "Chrome was closed. Scraping stopped."

ensure

  # Closes the Selenium browser session safely
  begin
    driver.quit
  rescue Selenium::WebDriver::Error::NoSuchWindowError
    # Handles the case where Chrome was already closed
  end

end # Ends the begin-rescue-ensure block
