module Mutations
  class UpdateNote < BaseMutation
    argument :id, ID, required: true
    argument :content, String, required: true

    field :note, Types::NoteType, null: true
    field :errors, [String], null: false

    def resolve(id:, content:)
      note = Note.joins(question: :topic)
           .where(topics: { user_id: context[:current_user].id })
           .find_by(id: id)

      return {
        note: nil,
        errors: ["Note not found"]
      } unless note

      if note.update(content: content)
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