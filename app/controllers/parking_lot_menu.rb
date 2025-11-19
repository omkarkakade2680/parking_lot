require "rubygems"

class ParkingLotMenu
  def self.run
    parking_lot_menu = new
    parking_lot_menu.run
  end

  def initialize
    @parking_lot_instance = Parking.new
  end

  #menu method
  def menu
    print "\n\n"
    puts "[1]".blue + " Create Parking Lot"
    puts "[2]".blue + " Parking Slot Allocation"
    puts "[3]".blue + " Parking car available capacity"
    puts "[4]".blue + " Registration numbers for cars of a particular Color"
    puts "[5]".blue + " Ticket number in which a car with a given registration number is placed"
    puts "[6]".blue + " Ticket numbers of all tickets where a car of a particular color is placed"
    puts "[7]".blue + " Cars With details"
    puts "[8]".blue + " Exit"
    print "Please enter your selection (between 1 to 8): ".green

    gets.chomp.to_i
  end

 
  def serve_menu_response(menu_response)
    case menu_response   
    when 1   
      @parking_lot_instance.create_parking_lot  
    when 2   
      Car.generate_car(@parking_lot_instance)
    when 3  
      @parking_lot_instance.parking_car_availability
    when 4
      Car.registration_number_by_color   
    when 5
      Car.ticket_number_by_registraion_number   
    when 6
      Car.ticket_number_by_car_color   
    when 7
      Car.car_with_details
    when 8
      clear_screen
      return false
    else   
      puts "Please choose between 1 to 8".red
    end   
    return true
  end

  def run
    while true
      break unless serve_menu_response(menu)
    end
  end

  private
    def clear_screen
        print "\ec"   # clear the console screen
    end
end


