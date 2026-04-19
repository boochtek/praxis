defmodule Praxis.Integration.SessionTest do
  use ExUnit.Case

  alias Praxis.Session

  defp warn_and_skip(var_name, description) do
    IO.puts([
      IO.ANSI.yellow_background(),
      IO.ANSI.black(),
      " WARNING ",
      IO.ANSI.reset(),
      " ",
      IO.ANSI.yellow(),
      "#{var_name} not set — skipping #{description} tests. ",
      "See .env.example for setup instructions.",
      IO.ANSI.reset()
    ])

    :skip
  end

  defp skip_without_env(var_name, description) do
    case System.get_env(var_name) do
      nil -> warn_and_skip(var_name, description)
      _key -> :ok
    end
  end

  describe "Anthropic" do
    @tag :integration
    setup do
      case skip_without_env("ANTHROPIC_API_KEY", "Anthropic") do
        :skip -> %{skip: true}
        :ok -> %{skip: false}
      end
    end

    test "sends a prompt and receives a response", %{skip: skip} do
      if skip do
        :ok
      else
        session = Session.new(:anthropic, "claude-sonnet-4-20250514")

        assert {:ok, response, updated_session} =
                 Session.chat(session, "Respond with only the word 'hello'")

        assert response =~ ~r/hello/i
        assert length(updated_session.messages) == 2
        assert Enum.at(updated_session.messages, 0).role == "user"
        assert Enum.at(updated_session.messages, 1).role == "assistant"
      end
    end
  end
end
