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
end
