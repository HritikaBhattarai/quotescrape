require 'csv' 

#CsvWriter class is created so to take quote objects and save their information 
class CsvWriter
  def initialize(filename)
    @filename = filename # @filename is instance var and can be accessed by other methods inside the same object, including export
    #and filename can only be available inside initialize as it is a local variable
  end
  #defines a method named export that accepts one parameter: quotes
  def export(quotes)
#File.exist? checks whether the file whose name is stored in @filename exists.
#File.zero Checks whether the file whose name is stored in @filename is empty or not
    write_header = !File.exist?(@filename) || File.zero?(@filename)

# csv << — writes a new row into the CSV file.
# ['Quote', 'Author', 'Tags'] — an array containing the three column headings.
# if write_header — writes this row only when write_header is true.

    CSV.open(@filename, 'a') do |csv|
      csv << ['Quote', 'Author', 'Tags'] if write_header

      quotes.each do |quote| #quotes.each loops through every element in the quotes array.
        csv << [quote.text, quote.author, quote.tags.join(', ')]
      end
    end

    puts "CSV updated successfully!"
  end
end
 