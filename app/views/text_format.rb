class String
  def colorize(colour_code)
    "\e[#{colour_code}m#{self}\e[0m"
  end

  def red
    colorize(31)
  end

  def green
    colorize(32)
  end

  def blue
    colorize(32)
  end

  def success
    colorize(100)
  end
end
  
  
  