# frozen_string_literal: true

module Spina
  module Streamfield
    class Engine < ::Rails::Engine
      config.before_initialize do
        ::Spina.config.tailwind_content.concat(
          Spina::Streamfield::Engine.root.glob("app/views/**/*.*").map(&:to_s)
        )
      end

      initializer "spina.streamfield.importmap" do
        ::Spina.config.importmap.draw do
          pin_all_from Spina::Streamfield::Engine.root.join("app/assets/javascripts/spina/controllers"),
                       under: "controllers",
                       to: "spina/controllers"
        end
      end

      config.to_prepare do
        ::Spina::Part.register(Spina::Parts::StreamField)
      end
    end
  end
end
