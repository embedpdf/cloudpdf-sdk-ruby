# frozen_string_literal: true

module CloudPDF
  module Types
    class ChangeItemFormsRepeat < Internal::Types::Model
      field :undone, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :as, -> { CloudPDF::Types::ChangeItemFormsRepeatAs }, optional: false, nullable: false

      field :fields, -> { Internal::Types::Array[CloudPDF::Types::FormField] }, optional: false, nullable: false

      field :widgets, -> { Internal::Types::Array[CloudPDF::Types::WidgetAnnotation] }, optional: false, nullable: false

      field :dropped, -> { Internal::Types::Array[CloudPDF::Types::ChangeItemFormsRepeatDroppedItem] }, optional: false, nullable: false

      field :calculation_order, -> { Internal::Types::Array[CloudPDF::Types::FormFieldRef] }, optional: true, nullable: false, api_name: "calculationOrder"

      field :meta, -> { CloudPDF::Types::FormMutationMeta }, optional: false, nullable: false
    end
  end
end
