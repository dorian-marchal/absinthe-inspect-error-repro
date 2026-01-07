defmodule Absinthe1400ReproWeb.Resolvers.Foo do
  # This resolver intentionally has a pattern matching error.
  # It expects `%{baz: baz}` but the query sends `%{bar: bar}`.
  # This triggers a FunctionClauseError, and when the error is displayed,
  # it tries to inspect the Resolution struct which contains the Blueprint.
  # The Blueprint's Inspect implementation uses SDL.Render which crashes on nil values.
  def foo(%{baz: baz}, _resolution) do
    {:ok, baz}
  end
end
