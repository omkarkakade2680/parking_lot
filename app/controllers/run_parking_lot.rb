# This file's sole purpose is to run the main application
# Having a separate file prevents the test suite from triggering a run command within crm.rb

require_relative '../parking'
require_relative 'parking_lot_menu'
require_relative "../views/text_format"
require_relative '../car'

ParkingLotMenu.run
