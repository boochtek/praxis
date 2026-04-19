defmodule Praxis.SessionTest do
  use ExUnit.Case, async: true

  alias Praxis.Session

  describe "new/2" do
    test "creates a session with provider and model" do
      session = Session.new(:anthropic, "claude-sonnet-4-20250514")

      assert session.provider == :anthropic
      assert session.model == "claude-sonnet-4-20250514"
      assert session.messages == []
    end

    test "creates a session with a different provider" do
      session = Session.new(:openai, "gpt-4.1-mini")

      assert session.provider == :openai
      assert session.model == "gpt-4.1-mini"
    end
  end
end
