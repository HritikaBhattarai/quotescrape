
require_relative '../scrape' # Loads the Scrape class to test the file

# this tells rspec which is a testing framework that we are going to write test for Scrape class
#describe is used to organize the test 
RSpec.describe Scrape do

  # Creates a fake browser driver for testing
  let(:driver) do# here let is used to define what vale a variable should have

#double created a test double, a fake object used during testing here as selenium opens chrome for testing but we dont want to open it 
#so a fake driver is created which provides sample HTML whenever page_source is called
# the below HTML is passed as a value for testing
    double("driver", page_source: '
      <div class="quote">
        <span class="text">Be yourself.</span>
        <small class="author">John</small>
        <a class="tag">life</a>
        <a class="tag">thinking</a> 
      </div>

      <div class="quote">
        <span class="text">Never give up.</span>
        <small class="author">Mary</small>
        <a class="tag">success</a>
      </div>
    ')
  end

  # Creates a Scrape object
  let(:scraper) { Scrape.new }

  # Tests whether the scraper extracts two quotes
  it "extracts all quotes from the HTML" do
    quotes = scraper.scrape_page(driver)

    expect(quotes.length).to eq(2)
  end

  # one it block is for one test case
  it "extracts the quote text" do #to check whether scrape correctly extracts the quotes text or not
    quotes = scraper.scrape_page(driver)#here call the scrape_page method and pass fake driver
   # so that our actual data can be passed in the driver and to compare actual with the testing one

    expect(quotes[0].text).to eq("Be yourself.")# here we are testing text attr of index 0 i.e. checks whether the actual value
#of the 1st quote text is equal to Be yourself.
  end

  # Tests whether the author is extracted correctly
  it "extracts the author name" do
    quotes = scraper.scrape_page(driver)

    expect(quotes[0].author).to eq("John")
  end

  # Tests whether all tags are extracted correctly
  it "extracts all tags" do
    quotes = scraper.scrape_page(driver)

    expect(quotes[0].tags).to eq(["life", "thinking"])
  end

  it "extracts the quote text" do
    quotes = scraper.scrape_page(driver)
    expect(quotes[1].text).to eq("Never give up.")
  end

  #to check whether scraper behaves correctly when a webpage has no quotes.
  it "returns an empty array when no quotes are present" do
#in page_source we are passing valid html with empty body
    empty_driver = double("driver", page_source: "<html><body></body></html>")

    quotes = scraper.scrape_page(empty_driver)

    expect(quotes).to eq([])
  end

end
