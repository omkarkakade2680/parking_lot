
require_relative './ticket'
require_relative './parking'
require_relative './helpers/application_helper'
require_relative './helpers/car_validator'

class Car
  include ApplicationHelper
  include CarValidator
  attr_accessor :car_with_details

  @@car_with_details = []
  
  # generate car
  def self.generate_car(parking_inst)
    @car = Car.new
    if parking_inst.parking_avaiability.nil? || parking_inst.car_parking_capacity == 0
      return @car.check_parking_lot(parking_inst.parking_avaiability, parking_inst.car_parking_capacity)
    end

    @car.get_car_details
    Parking.parking_capacity_count(parking_inst)
  end

  # parking lot is avaible or not
  def check_parking_lot(parking_avaiability, car_parking_capacity)
    return check_parking_lot_availability(parking_avaiability, car_parking_capacity)
  end

  # get car details
  def get_car_details
    car_with_registration_number = get_user_input('Enter Car Registration Number')
    car_with_color = get_user_input('Enter Car Color')
    add_car(car_with_registration_number, car_with_color)
  end

  # add car
  def add_car(car_reg_num, car_color)
    ticket = Ticket.generate_ticket_number

    @@car_with_details.push({ 'registration_number': car_reg_num,
                              'color': car_color,
                              'ticket': ticket })
    printf "Car no #{car_reg_num} Parked in the parking area"
  end

  # get registration number with specific color (Main Query 1)
  def self.registration_number_by_color
    @car = Car.new
    car_color =  @car.get_car_information('Enter Car Color').downcase
    cars_by_color = @car.get_cars(@@car_with_details, car_color)
    return @car.data_not_found_message("Car not found") if cars_by_color.empty?
    puts "Registration Number of car(s) with color #{car_color}"
    @car.print_query_excution(cars_by_color, 'registration_number')
  end

  # get ticket number by registration number (Main Query 2)
  def self.ticket_number_by_registraion_number
    @car = Car.new
    car_reg_number = @car.get_car_information('Enter Car Registration number')
    cars_by_registration_number = @car.car_with_reg_number(@@car_with_details, car_reg_number)
    return @car.data_not_found_message("No Car With Registration Number #{car_reg_number} found in parking lot") if cars_by_registration_number.empty?
    puts "Ticket Number of car with registration number #{car_reg_number}\n"
    @car.print_query_excution(cars_by_registration_number, 'ticket')
  end

  def car_with_reg_number(car_with_details, car_reg_number)
    cars_by_registration_number = car_with_details.select { |car_detail| 
      car_detail[:registration_number] == car_reg_number
    }
  end
  
  # get ticket number by car color (Main Query 3)
  def self.ticket_number_by_car_color
    @car = Car.new
    car_color =  @car.get_car_information('Enter Car Color').downcase
    cars_by_color =@car.get_cars(@@car_with_details, car_color)
    return @car.data_not_found_message("No Car With Color #{car_color} found in parking lot") if cars_by_color.empty?
    puts "Ticket Number of car(s) with color #{car_color}"
    @car.print_query_excution(cars_by_color, 'ticket')
  end

  def data_not_found_message(message)
    validation_message(message)
  end
 
  def get_cars(cars, car_color)
    return cars.select { |reg_car| reg_car[:color] == car_color }
  end

  def get_car_information(car_info_message)
    return get_user_input(car_info_message)
  end

  def print_query_excution(car_data, search_word)
    car_data.each do |car|
      puts car[search_word.to_sym]
    end
  end

  def self.car_with_details
    return puts "car not found" if @@car_with_details.empty?
    @car = Car.new
    headers = { registration_number: "Car Registration Number", color: "Car Color", ticket: "Car Ticket" }
    @car.print_table (headers)
  end

  def print_table(header)
    generate_table(header, @@car_with_details)
  end
end