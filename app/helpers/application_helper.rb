module ApplicationHelper
  def get_user_input(user_input)
    puts user_input
    gets.chomp
  end

  def get_ticket_input(user_input)
    puts user_input
    return "Tkt-No-#{gets.chomp}"
  end

  def success_message(success_message)
    puts success_message.success
  end

  def validation_message(validation_message)
    puts validation_message.red
  end

  def generate_table(header, data)
    columns = header.each_with_object({}) { |(col,label), empty_obj|
                empty_obj[col] = { label: label,
                width: [data.map { |g| g[col].size }.max, label.size].max } }
                

    generate_line(columns)

    generate_header(header, data, columns)
    
    generate_line(columns)

    generate_data(data, columns)
    
    generate_line(columns)
  end

  def generate_header(header, data, columns)
    return puts "| #{ columns.map { |_,g| g[:label].ljust(g[:width]) }.join(' | ') } |"
  end

  def generate_line(columns)
    puts "+-#{ columns.map { |_,g| "-"*g[:width] }.join("-+-") }-+"
  end

  def generate_data(data, columns)
    data.each { |a| write_line(a, columns) }
  end

  def write_line(a, columns)
    str = a.keys.map { |k| a[k].ljust(columns[k][:width])}.join(" | ")
    puts "| #{str} |"
  end
end