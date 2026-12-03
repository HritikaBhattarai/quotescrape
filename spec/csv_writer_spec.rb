
require_relative '../csv_writer' # Loads the CsvWriter class
require_relative '../quote' # Loads the Quote class

RSpec.describe CsvWriter do

  # Test 1: Checks whether a CSV file is created and saved
  it "creates and saves a CSV file" do
    filename = "test_quotes.csv" # Defines the name of the CSV file
    # CsvWriter.new("quotes.csv") creates a new object.
    # "quotes.csv" is passed to the initialize method.
    # @filename = filename stores "quotes.csv" in the instance variable.
    #Later, when we call writer.export(quotes), the export method uses that stored filename.
    writer = CsvWriter.new(filename) # Creates a CsvWriter object and passes the filename to its constructor

    writer.export([]) # Calls export with an empty array of quotes; this should create the CSV file and write the headers

    expect(File.exist?(filename)).to eq(true) # Checks whether the CSV file exists
    File.delete(filename) # Deletes the test file after checking
  end

  # Test 2: Checks whether the correct CSV headers are written
  it "writes the correct CSV headers" do
    filename = "test_quotes.csv"
    writer = CsvWriter.new(filename)

    writer.export([]) # Creates the CSV file and writes the headers

    data = CSV.read(filename) # Reads the CSV file and stores its contents in an array

    expect(data[0]).to eq(["Quote", "Author", "Tags"]) # Checks whether the first row contains the correct headers

    File.delete(filename)
  end

  # Test 3: Checks whether the correct quote text is saved
  it "saves the correct quote text" do
    filename = "test_quotes.csv"
    writer = CsvWriter.new(filename)

    quote = Quote.new("Be yourself.", "John", ["life", "thinking"]) # Creates a sample Quote object

    writer.export([quote]) # Passes the quote object inside an array to the export method

    data = CSV.read(filename) # Reads the saved CSV data

    expect(data[1][0]).to eq("Be yourself.") # Checks the quote text in the second row, first column

    File.delete(filename)
  end

  # Test 4: Checks whether the correct author is saved
  it "saves the correct quote author" do
    filename = "test_quotes.csv"
    writer = CsvWriter.new(filename)

    quote = Quote.new("Be yourself.", "John", ["life", "thinking"])

    writer.export([quote])

    data = CSV.read(filename)

    expect(data[1][1]).to eq("John") # Checks the author in the second row, second column

    File.delete(filename)
  end

  # Test 5: Checks whether the correct tags are saved
  it "saves the correct tags" do
    filename = "test_quotes.csv"
    writer = CsvWriter.new(filename)

    quote = Quote.new("Be yourself.", "John", ["life", "thinking"])

    writer.export([quote])

    data = CSV.read(filename)

    expect(data[1][2]).to eq("life, thinking") # Checks the tags in the second row, third column

    File.delete(filename)
  end

end
