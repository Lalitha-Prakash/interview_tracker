module Mutations
  class DeleteTopic < BaseMutation
    argument :id, ID, required: true

    field :message, String, null: false

    def resolve(id:)
      topic = context[:current_user].topics.find_by(id: id)

      return {
        message: "Topic not found"
      } unless topic

      topic.destroy

      {
        message: "Topic deleted successfully"
      }
    end
  end
end