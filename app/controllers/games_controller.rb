class GamesController < ApplicationController
  def new
  @letters = []
    10.times do
      @letters << ("A".."Z").to_a.sample
      @letterslist = @letters.join
    end
  end
  def score
      letters = params[:letterslist].chars
      word = params[:word].chars
      word.each do |letter|
        letter = letters
        letters = letters - letter
      end
  end
end
