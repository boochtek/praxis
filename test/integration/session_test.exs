defmodule Praxis.Integration.SessionTest do
  use ExUnit.Case

  alias Praxis.Session

  # Check provider availability at compile time.
  # Recompile test files after changing .env: mix test --force
  @anthropic_available not is_nil(System.get_env("ANTHROPIC_API_KEY"))
  @openai_available not is_nil(System.get_env("OPENAI_API_KEY"))
  @ollama_available (fn ->
                       try do
                         case System.cmd("ollama", ["list"], stderr_to_stdout: true) do
                           {_output, 0} -> true
                           _ -> false
                         end
                       rescue
                         _ -> false
                       end
                     end).()

  warn_skipped = fn reason ->
    IO.puts([
      IO.ANSI.yellow_background(),
      IO.ANSI.black(),
      " WARNING ",
      IO.ANSI.reset(),
      " ",
      IO.ANSI.yellow(),
      reason,
      IO.ANSI.reset()
    ])
  end

  unless @anthropic_available do
    warn_skipped.(
      "ANTHROPIC_API_KEY not set — Anthropic integration tests will be skipped. See .env.example for setup instructions."
    )
  end

  unless @openai_available do
    warn_skipped.(
      "OPENAI_API_KEY not set — OpenAI integration tests will be skipped. See .env.example for setup instructions."
    )
  end

  unless @ollama_available do
    warn_skipped.(
      "Ollama not running — Ollama integration tests will be skipped. Start with: ollama serve"
    )
  end

  defp assert_chat_response(provider, model) do
    session = Session.new(provider, model)

    assert {:ok, response, updated_session} =
             Session.chat(session, "Respond with only the word 'hello'")

    assert response =~ ~r/hello/i
    assert [%{role: "user"}, %{role: "assistant"}] = updated_session.messages
  end

  describe "Anthropic" do
    @tag :integration
    @tag :cloud
    @tag skip: !@anthropic_available

    test "sends a prompt and receives a response" do
      assert_chat_response(:anthropic, "claude-sonnet-4-20250514")
    end
  end

  describe "OpenAI" do
    @tag :integration
    @tag :cloud
    @tag skip: !@openai_available

    test "sends a prompt and receives a response" do
      assert_chat_response(:openai, "gpt-4.1-mini")
    end
  end

  describe "Ollama" do
    @tag :integration
    @tag skip: !@ollama_available

    test "sends a prompt and receives a response" do
      assert_chat_response(:ollama, "gemma4:latest")
    end
  end
end
