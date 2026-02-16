require "open-uri"
require "json"

class GamesController < ApplicationController
  def new
    charset = ('A'..'Z').to_a
    @letters = Array.new(10) { charset.sample }
  end

  def score
    @grid = params[:letters].split(" ")
    @user_word_chars = params[:word].upcase.chars
    grid_copy = @grid.dup
    @included = true
    @user_word_chars.each do |char| 
      if grid_copy.include?(char)
        index = grid_copy.find_index(char)
        grid_copy.delete_at(index)
      else
        @included = false
        break
      end
    end
    url = "https://dictionary.lewagon.com/#{params[:word]}"
    response = URI.open(url).read
    data = JSON.parse(response)
    @is_word = data["found"]
  end
end
