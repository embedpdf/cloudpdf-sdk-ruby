# frozen_string_literal: true

module CloudPDF
  module Types
    class FieldAssignment < Internal::Types::Model
      extend CloudPDF::Internal::Types::Union

      discriminant :kind

      member -> { CloudPDF::Types::FieldAssignmentGroup }, key: "GROUP"

      member -> { CloudPDF::Types::FieldAssignmentAnyone }, key: "ANYONE"

      member -> { CloudPDF::Types::FieldAssignmentUnassigned }, key: "UNASSIGNED"
    end
  end
end
