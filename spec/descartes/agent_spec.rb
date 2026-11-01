# frozen_string_literal: true

require "spec_helper"

RSpec.describe Descartes::Agent::Base do
  describe "Zero-Config ENV direct-drive LLM initialization" do
    let(:saved_env) { ENV.to_h }

    after do
      ENV.clear
      saved_env.each { |k, v| ENV[k] = v }
    end

    it "initializes LLM directly from LLM_BASE_URL without needing a profile" do
      ENV["LLM_BASE_URL"] = "http://workbuddy2api.railway.internal:48787/v1"
      ENV["LLM_MODEL"] = "deepseek-v4.1-flash"
      ENV["LLM_API_KEY"] = "custom-key-123"

      agent = described_class.new(name: "direct_agent")
      expect(agent.llm.model).to eq("deepseek-v4.1-flash")
      expect(agent.llm.adapter.base_url).to eq("http://workbuddy2api.railway.internal:48787/v1")
      expect(agent.llm.adapter.api_key).to eq("custom-key-123")
    end

    it "supports OPENAI_BASE_URL and OPENAI_MODEL as standard aliases" do
      ENV.delete("LLM_BASE_URL")
      ENV["OPENAI_BASE_URL"] = "http://127.0.0.1:11434/v1"
      ENV["OPENAI_MODEL"] = "llama3:latest"
      ENV["OPENAI_API_KEY"] = "ollama"

      agent = described_class.new(name: "direct_agent")
      expect(agent.llm.model).to eq("llama3:latest")
      expect(agent.llm.adapter.base_url).to eq("http://127.0.0.1:11434/v1")
      expect(agent.llm.adapter.api_key).to eq("ollama")
    end
  end
end
