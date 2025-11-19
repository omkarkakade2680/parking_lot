require_relative './helpers/application_helper'
require_relative './helpers/parking_validator'
require_relative './car'

class Parking
  include ApplicationHelper
  include ParkingValidator

  attr_accessor :car_parking_capacity, :parking_avaiability

  def initialize
    @car_parking_capacity = 0
    @parking_avaiability = nil
  end

  # menu - 1 : create parking lot
  def create_parking_lot
    return check_parking_exist if !@parking_avaiability.nil?

    @parking_avaiability = @car_parking_capacity = get_user_input('Enter Parking Lot Capacity:').to_i
    printf "Parking Lot with #{@car_parking_capacity} slot(s) created"
  end

  def self.parking_capacity_count(insta)
    insta.car_parking_capacity -= 1
    @parking_avaiability = @car_parking_capacity = insta.car_parking_capacity
  end

  # menu - 3 : In parking car- Car availabily
  def parking_car_availability
    if @parking_avaiability.nil?
      return puts "parking lot(s) not available ,please create a parking lot before proceding"
    end

    puts "#{@car_parking_capacity} slot(s) available"
  end
end
