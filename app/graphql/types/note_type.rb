module Types
  class NoteType < Types::BaseObject
    field :id, ID, null:false
    field :content, String, null:false

    field :question, Types::QuestionType, null:false
  end
end