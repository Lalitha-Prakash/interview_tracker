module Mutations
  class CreateQuestion < BaseMutation
    argument :title, String, required: true
    argument :difficulty, String, required: true
    argument :status, String, required: true
    argument :topic_id, ID, required: true

    field :question, Types::QuestionType, null: true
    field :errors, [String], null: false

    def resolve(title:, difficulty:, status:, topic_id:)
      question = Question.new(
        title: title,
        difficulty: difficulty,
        status: status,
        topic_id: topic_id
      )

      if question.save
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