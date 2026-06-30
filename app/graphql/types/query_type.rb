# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject

    field :topics, [Types::TopicType], null: false
    field :questions, [Types::QuestionType], null: false
    field :notes, [Types::NoteType], null: false
    field :users, [Types::UserType], null: false

    def topics
      raise GraphQL::ExecutionError, "Unauthorized" unless context[:current_user]
      context[:current_user].topics
    end

    def questions
      Question.all
    end

    def notes
      Note.all
    end

    def users
      User.all
    end

  end
end