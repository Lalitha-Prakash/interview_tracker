module Types
  class QuestionType < Types::BaseObject
    field :id, ID, null: false
    field :title, String, null:false
    field :difficulty, String, null:false
    field :status, String, null:false

    field :topic, Types::TopicType, null:false
    field :notes, [Types::NoteType], null:true
  end
end