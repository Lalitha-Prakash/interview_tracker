module Mutations
  class UpdateQuestion < BaseMutation
    argument :id, ID, required: true
    argument :title, String, required: true
    argument :difficulty, String, required: true
    argument :status, String, required: true

    field :question, Types::QuestionType, null: true
    field :errors, [String], null: false

    def resolve(id:, title:, difficulty:, status:)
      question = context[:current_user]
             .topics
             .joins(:questions)
             .select("questions.*")
             .find_by("questions.id = ?", id)

      return {
        question: nil,
        errors: ["Question not found"]
      } unless question

      if question.update(
        title: title,
        difficulty: difficulty,
        status: status
      )
        {
          question: question,
          errors: []
        }
      else
        {
          question: nil,
          errors: question.errors.full_messages
        }
      end
    end
  end
end