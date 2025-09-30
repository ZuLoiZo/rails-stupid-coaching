class QuestionsController < ApplicationController
  def ask
  end

  def answer
    @question = params[:question]
    if @question == "I am going to work"
      @answer = "Great!"
    elsif @question&.end_with?("?")
      @answer = "Silly question, get dressed and go to work!"
    else
      @answer = "I don't care, get dressed and go to work!"
    end
    # Stocker la question et la réponse dans la session
    session[:question] = @question
    session[:answer] = @answer
    # Rediriger vers une nouvelle action
    redirect_to show_answer_path
  end

  def show_answer
    @question = session[:question]
    @answer = session[:answer]
  end
end
