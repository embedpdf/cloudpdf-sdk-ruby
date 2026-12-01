# frozen_string_literal: true

module CloudPDF
  module Types
    class FormFieldDraftRadio < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :read_only, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "readOnly"

      field :required, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :no_export, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "noExport"

      field :alternate_name, -> { String }, optional: true, nullable: false, api_name: "alternateName"

      field :mapping_name, -> { String }, optional: true, nullable: false, api_name: "mappingName"

      field :group_id, -> { String }, optional: true, nullable: false, api_name: "groupId"

      field :assignment, -> { CloudPDF::Types::FieldAssignment }, optional: true, nullable: false

      field :purpose, -> { String }, optional: true, nullable: false

      field :placeholder, -> { String }, optional: true, nullable: false

      field :actions, -> { CloudPDF::Types::FieldActionsPatch }, optional: true, nullable: false

      field :widgets, -> { Internal::Types::Array[CloudPDF::Types::WidgetPlacement] }, optional: true, nullable: false

      field :radios_in_unison, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "radiosInUnison"

      field :no_toggle_to_off, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "noToggleToOff"
    end
  end
end
