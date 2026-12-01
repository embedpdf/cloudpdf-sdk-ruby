# frozen_string_literal: true

module CloudPDF
  module Types
    class ChangeOpFormsRepeat < Internal::Types::Model
      field :field, -> { CloudPDF::Types::FormFieldRef }, optional: false, nullable: false

      field :pages, -> { CloudPDF::Types::ChangeOpFormsRepeatPages }, optional: false, nullable: false

      field :as, -> { CloudPDF::Types::ChangeOpFormsRepeatAs }, optional: true, nullable: false

      field :object_numbers, -> { Internal::Types::Array[Integer] }, optional: true, nullable: false, api_name: "objectNumbers"
    end
  end
end
