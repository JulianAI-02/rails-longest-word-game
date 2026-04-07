require "json"
require "open-uri"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end

  def score
  @word = params[:word].upcase
  @letters = params[:letters].split

  @included = included?(@word, @letters)
  @english_word = english_word?(@word)
  end

private
  # Hier prüfen wir zwei Dinge:
  # 1. Ist das Wort aus den Buchstaben machbar?
  # 2. Ist das Wort ein echtes englisches Wort? (via API)

  def included?(word, letters)
    word.chars.all? { |letter| word.count(letter) <= letters.count(letter) }
  end

  def english_word?(word)
    response = URI.open("https://dictionary.lewagon.com/#{word}")
    json = JSON.parse(response.read)
    json["found"]
  end
end
