defmodule Praxis.Integration.SessionTest do
  use ExUnit.Case

  alias Praxis.Session

  # Check provider availability at compile time.
  # Recompile test files after changing .env: mix test --force
  @anthropic_available not is_nil(System.get_env("ANTHROPIC_API_KEY"))

  unless @anthropic_available do
    IO.puts([
      IO.ANSI.yellow_background(),
      IO.ANSI.black(),
      " WARNING ",
      IO.ANSI.reset(),
      " ",
      IO.ANSI.yellow(),
      "ANTHROPIC_API_KEY not set — Anthropic integration tests will be skipped. ",
      "See .env.example for setup instructions.",
      IO.ANSI.reset()
    ])
  end

  describe "Anthropic" do
    @tag :integration
    @tag skip: !@anthropic_available

    test "sends a prompt and receives a response" do
      session = Session.new(:anthropic, "claude-sonnet-4-20250514")

      assert {:ok, response, updated_session} =
               Session.chat(session, "Respond with only the word 'hello'")

      assert response =~ ~r/hello/i
      assert length(updated_session.messages) == 2
      assert Enum.at(updated_session.messages, 0).role == "user"
      assert Enum.at(updated_session.messages, 1).role == "assistant"
    end
  end

  @openai_available not is_nil(System.get_env("OPENAI_API_KEY"))

  unless @openai_available do
    IO.puts([
      IO.ANSI.yellow_background(),
      IO.ANSI.black(),
      " WARNING ",
      IO.ANSI.reset(),
      " ",
      IO.ANSI.yellow(),
      "OPENAI_API_KEY not set — OpenAI integration tests will be skipped. ",
      "See .env.example for setup instructions.",
      IO.ANSI.reset()
    ])
  end

  describe "OpenAI" do
    @tag :integration
    @tag skip: !@openai_available

    test "sends a prompt and receives a response" do
      session = Session.new(:openai, "gpt-4.1-mini")

      assert {:ok, response, updated_session} =
               Session.chat(session, "Respond with only the word 'hello'")

      assert response =~ ~r/hello/i
      assert length(updated_session.messages) == 2
      assert Enum.at(updated_session.messages, 0).role == "user"
      assert Enum.at(updated_session.messages, 1).role == "assistant"
    end
  end

  @ollama_available (fn ->
                       case System.cmd("ollama", ["list"], stderr_to_stdout: true) do
                         {_output, 0} -> true
                         _ -> false
                       end
                     end).()

  unless @ollama_available do
    IO.puts([
      IO.ANSI.yellow_background(),
      IO.ANSI.black(),
      " WARNING ",
      IO.ANSI.reset(),
      " ",
      IO.ANSI.yellow(),
      "Ollama not running — Ollama integration tests will be skipped. ",
      "Start with: ollama serve",
      IO.ANSI.reset()
    ])
  end

  describe "Ollama" do
    @tag :integration
    @tag skip: !@ollama_available

    test "sends a prompt and receives a response" do
      session = Session.new(:ollama, "gemma4:latest")

      assert {:ok, response, updated_session} =
               Session.chat(session, "Respond with only the word 'hello'")

      assert response =~ ~r/hello/i
      assert length(updated_session.messages) == 2
      assert Enum.at(updated_session.messages, 0).role == "user"
      assert Enum.at(updated_session.messages, 1).role == "assistant"
    end
  end
end
