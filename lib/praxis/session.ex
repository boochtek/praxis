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

    case ExLLM.chat(session.provider, messages, model: session.model) do
      {:ok, response} ->
        assistant_message = %{role: "assistant", content: response.content}
        updated_session = %{session | messages: messages ++ [assistant_message]}
        {:ok, response.content, updated_session}

      {:error, reason} ->
        {:error, reason}
    end
  end
end
