require_relative '../helpers/application_helper'

module ParkingValidator
  include ApplicationHelper
	
	def check_parking_exist
		return validation_message ('Parking lot is already created')
	end
end