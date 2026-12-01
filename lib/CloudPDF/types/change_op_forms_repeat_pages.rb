# frozen_string_literal: true

module CloudPDF
  module Types
    class ChangeOpFormsRepeatPages < Internal::Types::Model
      extend CloudPDF::Internal::Types::Union

      member -> { CloudPDF::Types::ChangeOpFormsRepeatPagesZero }

      member -> { Internal::Types::Array[CloudPDF::Types::PageRef] }
    end
  end
end
