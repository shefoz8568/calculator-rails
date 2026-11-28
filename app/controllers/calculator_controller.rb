class CalculatorController < ApplicationController
  def index
  end

  def calculate
    @num1 = params[:num1].to_s.strip
    @num2 = params[:num2].to_s.strip
    @operation = params[:operation]

    a = Float(@num1, exception: false)
    b = Float(@num2, exception: false)

    if a.nil? || b.nil?
      @error = "Please enter valid numbers in both fields."
    else
      case @operation
      when "add"
        @result = a + b
      when "subtract"
        @result = a - b
      when "multiply"
        @result = a * b
      when "divide"
        if b.zero?
          @error = "Error: division by zero is not allowed."
        else
          @result = a / b
        end
      else
        @error = "Please choose a valid operation."
      end
    end

    render :index
  end
end
