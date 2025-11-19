require_relative '../app/car'

describe Car do
  before(:each) do
    @car = Car.new
  end

  it 'add_Car' do
    puts "\n\n========================================="
    car_with_details = [{
      registration_number: "MH-09-CP-2681",
      color: "Black",
    }]
    expect(@car.add_car(car_with_details[0][:registration_number], car_with_details[0][:color]))
    puts "\n\n========================================="
  end


  it 'Registration Number by color' do
    car_with_details = [{
      registration_number: "MH-09-CP-2680",
      color: "Black",
      ticket: 1
    }]
    @car.add_car(car_with_details[0][:registration_number], car_with_details[0][:color])
    cars_by_color = @car.get_cars(car_with_details, 'Black')
    puts "\n"
    expect(@car.print_query_excution(cars_by_color, 'registration_number'))
    puts "\n\n========================================="
  end

  it 'Get ticket number by registration number' do
    car_with_details = [{
      registration_number: "MH-09-CP-2680",
      color: "Black",
      ticket: 1
    }]
    @car.add_car(car_with_details[0][:registration_number], car_with_details[0][:color])
    cars_by_reg_no = @car.car_with_reg_number(car_with_details, 'MH-09-CP-2680')
    puts "\n"
    expect(@car.print_query_excution(cars_by_reg_no, 'ticket'))
    puts "\n\n========================================="
  end

  it 'Get ticket number by color' do
    car_with_details = [{
      registration_number: "MH-09-CP-2680",
      color: "Black",
      ticket: 1
    }]
    @car.add_car(car_with_details[0][:registration_number], car_with_details[0][:color])
    cars_by_color = @car.get_cars(car_with_details, 'Black')
    puts "\n"
    expect(@car.print_query_excution(cars_by_color, 'ticket'))
    puts "\n\n========================================="
  end
end
