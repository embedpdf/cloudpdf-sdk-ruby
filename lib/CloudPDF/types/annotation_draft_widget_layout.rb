# frozen_string_literal: true

module CloudPDF
  module Types
    module AnnotationDraftWidgetLayout
      extend CloudPDF::Internal::Types::Enum

      CAPTION = "caption"
      IMAGE = "image"
      CAPTION_BELOW = "caption-below"
      CAPTION_ABOVE = "caption-above"
      CAPTION_RIGHT = "caption-right"
      CAPTION_LEFT = "caption-left"
      CAPTION_OVER = "caption-over"
    end
  end
end
