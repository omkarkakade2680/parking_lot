
class Ticket

  attr_accessor :ticket_number
  @ticket_number = 0

  def self.generate_ticket_number
    return "tkt_No_#{@ticket_number += 1}"
  end
end