# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    # TODO: remove me
    field :test_field, String, null: false,
      description: "An example field added by the generator"
    def test_field
      "Hello World"
    end
  end
end

module Types
  class MutationType < Types::BaseObject
    field :signup_user, mutation: Mutations::SignupUser
    field :login_user, mutation: Mutations::LoginUser
    
    field :create_topic, mutation: Mutations::CreateTopic
    field :update_topic, mutation: Mutations::UpdateTopic
    field :delete_topic, mutation: Mutations::DeleteTopic

    field :create_question, mutation: Mutations::CreateQuestion
    field :update_question, mutation: Mutations::UpdateQuestion
    field :delete_question, mutation: Mutations::DeleteQuestion

    field :create_note, mutation: Mutations::CreateNote
    field :update_note, mutation: Mutations::UpdateNote
    field :delete_note, mutation: Mutations::DeleteNote
  end
end