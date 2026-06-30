module Mutations
  class CreateNote < BaseMutation
    argument :content, String, required: true
    argument :question_id, ID, required: true

    field :note, Types::NoteType, null: true
    field :errors, [String], null: false

    def resolve(content:, question_id:)
      note = Note.new(
        content: content,
        question_id: question_id
      )

      if note.save
        {
          note: note,
          errors: []
        }
      else
        {
          note: nil,
          errors: note.errors.full_messages
        }
      end
    end
  end
end