require_relative '../app/parking'
require_relative "../app/views/text_format"

describe Parking do
  before(:each) do
    @parking = Parking.new
  end

  describe '#create_parking_lot' do
    it "create a parking Lot with 15 capacity" do
      @parking.stub(:gets) {'15' }
      @parking.create_parking_lot
      expect(@parking.car_parking_capacity).to eq(15)
      puts "\n\n========================================="
    end
  end

  describe '#check_parking_lot' do
    it "returns the parking lot created message" do
      @parking.stub(:gets) { '15' }
      @parking.create_parking_lot
      puts "\n"
      expect(@parking.create_parking_lot)
      puts "\n\n========================================="
    end
  end
end
