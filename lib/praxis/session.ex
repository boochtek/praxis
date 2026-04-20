defmodule Praxis.Session do
  @moduledoc """
  A conversation session with an LLM provider.

  Holds provider configuration and message history.
  """

  @enforce_keys [:provider, :model]
  defstruct [:provider, :model, messages: []]

  @type t :: %__MODULE__{
          provider: atom(),
          model: String.t(),
          messages: [message()]
        }

  @type message :: %{
          required(:role) => String.t(),
          required(:content) => String.t()
        }

  @spec new(atom(), String.t()) :: t()
  def new(provider, model) do
    %__MODULE__{provider: provider, model: model}
  end

  @spec chat(t(), String.t() | message()) :: {:ok, String.t(), t()} | {:error, term()}
  def chat(%__MODULE__{} = session, message) when is_binary(message) do
    chat(session, %{role: "user", content: message})
  end

  def chat(%__MODULE__{} = session, %{role: _role, content: _content} = message) do
    messages = session.messages ++ [message]

    case call_llm(session.provider, messages, model: session.model) do
      {:ok, content} ->
        assistant_message = %{role: "assistant", content: content}
        updated_session = %{session | messages: messages ++ [assistant_message]}
        {:ok, content, updated_session}

      {:error, reason} ->
        {:error, reason}
    end
  end

  # Workaround for ExLLM v0.8.1 bug: Ollama provider expects
  # {:ok, %{status: 200, body: _}} from HTTPClient.post_json,
  # but it returns {:ok, body} directly. The raw Ollama response
  # leaks through as a CaseClauseError.
  defp call_llm(provider, messages, opts) do
    ExLLM.chat(provider, messages, opts)
    |> extract_content()
  rescue
    e in CaseClauseError ->
      case e.term do
        {:ok, %{"message" => %{"content" => content}}} -> {:ok, content}
        _ -> reraise e, __STACKTRACE__
      end
  end

  defp extract_content({:ok, response}), do: {:ok, response.content}
  defp extract_content({:error, _} = error), do: error
end
