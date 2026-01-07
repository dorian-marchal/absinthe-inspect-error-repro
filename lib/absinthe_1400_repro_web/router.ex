defmodule Absinthe1400ReproWeb.Router do
  use Absinthe1400ReproWeb, :router

  pipeline :api do
    plug(:accepts, ["json"])
  end

  scope "/api" do
    pipe_through(:api)

    forward("/graphql", Absinthe.Plug, schema: Absinthe1400ReproWeb.Schema)
  end
end
