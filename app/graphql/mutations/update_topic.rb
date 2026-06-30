module Mutations
  class UpdateTopic < BaseMutation
    argument :id, ID, required: true
    argument :name, String, required: true

    field :topic, Types::TopicType, null: true
    field :errors, [String], null: false

    def resolve(id:, name:)
      topic = context[:current_user].topics.find_by(id: id)

      return {
        topic: nil,
        errors: ["Topic not found"]
      } unless topic

      if topic.update(name: name)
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