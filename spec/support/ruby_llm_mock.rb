# frozen_string_literal: true

module RubyLLM
  class LLMService
    attr_reader :options, :model, :adapter

    def initialize(**args)
      @options = args
      @model = args[:model]
      @adapter = Struct.new(:base_url, :api_key).new(args[:base_url], args[:api_key])
    end

    def call_with_system(**args); end
  end
end
