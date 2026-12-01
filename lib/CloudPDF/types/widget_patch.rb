# frozen_string_literal: true

module CloudPDF
  module Types
    class WidgetPatch < Internal::Types::Model
      field :subtype, -> { CloudPDF::Types::WidgetPatchSubtype }, optional: true, nullable: false

      field :ref, -> { Object }, optional: true, nullable: false

      field :page, -> { Object }, optional: true, nullable: false

      field :has_appearance, -> { Object }, optional: true, nullable: false, api_name: "hasAppearance"

      field :appearance_state, -> { Object }, optional: true, nullable: false, api_name: "appearanceState"

      field :structure_position, -> { Object }, optional: true, nullable: false, api_name: "structurePosition"

      field :nm, -> { String }, optional: true, nullable: false

      field :rect, -> { CloudPDF::Types::WidgetPatchRect }, optional: true, nullable: false

      field :contents, -> { String }, optional: true, nullable: false

      field :subject, -> { String }, optional: true, nullable: false

      field :blend_mode, -> { CloudPDF::Types::WidgetPatchBlendMode }, optional: true, nullable: false, api_name: "blendMode"

      field :invisible, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :hidden, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :print, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :no_zoom, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "noZoom"

      field :no_rotate, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "noRotate"

      field :no_view, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "noView"

      field :read_only, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "readOnly"

      field :locked, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :toggle_no_view, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "toggleNoView"

      field :locked_contents, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "lockedContents"

      field :reply, -> { CloudPDF::Types::WidgetPatchReply }, optional: true, nullable: false

      field :popup, -> { Object }, optional: true, nullable: false

      field :group_id, -> { String }, optional: true, nullable: false, api_name: "groupId"

      field :author, -> { Object }, optional: true, nullable: false

      field :created_at, -> { Object }, optional: true, nullable: false, api_name: "createdAt"

      field :modified_at, -> { Object }, optional: true, nullable: false, api_name: "modifiedAt"

      field :user_id, -> { Object }, optional: true, nullable: false, api_name: "userId"

      field :created_by, -> { Object }, optional: true, nullable: false, api_name: "createdBy"

      field :modified_by, -> { Object }, optional: true, nullable: false, api_name: "modifiedBy"

      field :imported_by, -> { Object }, optional: true, nullable: false, api_name: "importedBy"

      field :actions, -> { CloudPDF::Types::WidgetPatchActions }, optional: true, nullable: false

      field :box, -> { CloudPDF::Types::WidgetPatchBox }, optional: true, nullable: false

      field :rotation, -> { Integer }, optional: true, nullable: false

      field :color, -> { String }, optional: true, nullable: false

      field :interior_color, -> { String }, optional: true, nullable: false, api_name: "interiorColor"

      field :stroke_width, -> { Integer }, optional: true, nullable: false, api_name: "strokeWidth"

      field :border_style, -> { CloudPDF::Types::WidgetPatchBorderStyle }, optional: true, nullable: false, api_name: "borderStyle"

      field :dash_array, -> { Internal::Types::Array[Integer] }, optional: true, nullable: false, api_name: "dashArray"

      field :font_family, -> { String }, optional: true, nullable: false, api_name: "fontFamily"

      field :font_size, -> { Integer }, optional: true, nullable: false, api_name: "fontSize"

      field :font_color, -> { String }, optional: true, nullable: false, api_name: "fontColor"

      field :text_align, -> { CloudPDF::Types::WidgetPatchTextAlign }, optional: true, nullable: false, api_name: "textAlign"

      field :caption, -> { String }, optional: true, nullable: false

      field :check_style, -> { CloudPDF::Types::WidgetPatchCheckStyle }, optional: true, nullable: false, api_name: "checkStyle"

      field :layout, -> { CloudPDF::Types::WidgetPatchLayout }, optional: true, nullable: false

      field :field, -> { Object }, optional: true, nullable: false

      field :field_kind, -> { Object }, optional: true, nullable: false, api_name: "fieldKind"

      field :has_mark, -> { Object }, optional: true, nullable: false, api_name: "hasMark"
    end
  end
end
