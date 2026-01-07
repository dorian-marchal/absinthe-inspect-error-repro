defmodule Absinthe1400Repro.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Absinthe1400ReproWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:absinthe_1400_repro, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Absinthe1400Repro.PubSub},
      # Start a worker by calling: Absinthe1400Repro.Worker.start_link(arg)
      # {Absinthe1400Repro.Worker, arg},
      # Start to serve requests, typically the last entry
      Absinthe1400ReproWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Absinthe1400Repro.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    Absinthe1400ReproWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
