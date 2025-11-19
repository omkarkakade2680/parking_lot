require_relative '../helpers/application_helper'

module CarValidator
  include ApplicationHelper
	
  def check_parking_lot_availability(car_parking_availability, car_parking_capacity)
		return validation_message('Parking Lot is not created. Please create a Parking Lot') if car_parking_availability.nil?
		return validation_message('Parking Full, no parking slot(s) available') if car_parking_capacity == 0
	end
end