defmodule PraxisTest do
  use ExUnit.Case
  doctest Praxis

  test "greets the world" do
    assert Praxis.hello() == :world
  end
end
