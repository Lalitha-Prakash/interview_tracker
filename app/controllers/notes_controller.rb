class NotesController < ApplicationController
before_action :authenticate_user
  def index
    render json: Note.where(question_id: params[:question_id])
  end

  def show
    note = Note.find(params[:id])
    render json: note
  end

  def create
    Rails.logger.info "Creating note for question ID: #{params[:question_id]}"

    note = Note.new(note_params)

    if note.save
      Rails.logger.info "Note created with ID: #{note.id}"

      render json: note, status: :created
    else
      Rails.logger.error "Note creation failed: #{note.errors.full_messages}"

      render json: note.errors,
             status: :unprocessable_entity
    end
  end

  def update
    note = Note.find(params[:id])

    Rails.logger.info "Updating note ID: #{note.id}"

    if note.update(note_params)
      Rails.logger.info "Note updated successfully"

      render json: note
    else
      Rails.logger.error "Note update failed"

      render json: note.errors,
             status: :unprocessable_entity
    end
  end

  def destroy
    note = Note.find(params[:id])

    Rails.logger.warn "Deleting note ID: #{note.id}"

    note.destroy

    head :no_content
  end

  private

def note_params
  params.permit(:content, :question_id)
end
end