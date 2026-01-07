defmodule Absinthe1400ReproWeb.Schema do
  use Absinthe.Schema

  query do
    field :foo, :string do
      arg(:bar, :string)
      resolve(&Absinthe1400ReproWeb.Resolvers.Foo.foo/2)
    end
  end
end
