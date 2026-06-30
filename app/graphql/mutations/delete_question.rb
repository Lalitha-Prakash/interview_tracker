module Mutations
  class DeleteQuestion < BaseMutation
    argument :id, ID, required: true

    field :message, String, null: false

    def resolve(id:)
      question = context[:current_user]
             .topics
             .joins(:questions)
             .select("questions.*")
             .find_by("questions.id = ?", id)

      return {
        message: "Question not found"
      } unless question

      question.destroy

      {
        message: "Question deleted successfully"
      }
    end
  end
end