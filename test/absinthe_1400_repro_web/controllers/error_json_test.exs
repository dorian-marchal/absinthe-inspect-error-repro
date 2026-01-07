defmodule Absinthe1400ReproWeb.ErrorJSONTest do
  use Absinthe1400ReproWeb.ConnCase, async: true

  test "renders 404" do
    assert Absinthe1400ReproWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert Absinthe1400ReproWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
