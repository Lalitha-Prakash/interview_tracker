module Mutations
  class CreateTopic < BaseMutation
    argument :name, String, required: true

    field :topic, Types::TopicType, null: true
    field :errors, [String], null: false

    def resolve(name:)
      raise GraphQL::ExecutionError, "Unauthorized" unless context[:current_user]

      topic = context[:current_user].topics.new(
        name: name
      )

      if topic.save
        {
          topic: topic,
          errors: []
        }
      else
        {
          topic: nil,
          errors: topic.errors.full_messages
        }
      end
    end
  end
end