# frozen_string_literal: true

module CloudPDF
  module Types
    class FieldAssignmentGroup < Internal::Types::Model
      field :group_id, -> { String }, optional: false, nullable: false, api_name: "groupId"
    end
  end
end
