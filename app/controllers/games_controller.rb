class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end

  def score
    def score
  @word = params[:word].upcase
  @letters = params[:letters].split # Macht aus dem String wieder ein Array

      # Hier prüfen wir zwei Dinge:
      # 1. Ist das Wort aus den Buchstaben machbar?
      # 2. Ist das Wort ein echtes englisches Wort? (via API)
    end
  end
end
