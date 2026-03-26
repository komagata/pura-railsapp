# frozen_string_literal: true

require "image_processing/pura"

module ActiveStorage
  module Transformers
    class PuraTransformer < ImageProcessingTransformer
      private

      def processor
        ImageProcessing::Pura
      end
    end
  end
end

# Force set after engine initialization
ActiveSupport.on_load(:active_storage_blob) do
  ActiveStorage.variant_transformer = ActiveStorage::Transformers::PuraTransformer
end
