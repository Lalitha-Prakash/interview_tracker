module Mutations
  class DeleteNote < BaseMutation
    argument :id, ID, required: true

    field :message, String, null: false

    def resolve(id:)
      note = Note.joins(question: :topic)
           .where(topics: { user_id: context[:current_user].id })
           .find_by(id: id)

      return {
        message: "Note not found"
      } unless note

      note.destroy

      {
        message: "Note deleted successfully"
      }
    end
  end
end