module Types
  class TopicType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false

    field :user, Types::UserType, null: false
    field :questions, [Types::QuestionType], null: true
  end
end