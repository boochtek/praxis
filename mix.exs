defmodule Praxis.MixProject do
  use Mix.Project

  def project do
    [
      app: :praxis,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: "A self-organizing team of AI agents that collaborates to build software"
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Praxis.Application, []}
    ]
  end

  defp deps do
    [
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:ex_llm, "~> 0.8"}
    ]
  end
end
