# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :absinthe_1400_repro,
  generators: [timestamp_type: :utc_datetime]

# Configure the endpoint
config :absinthe_1400_repro, Absinthe1400ReproWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [json: Absinthe1400ReproWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: Absinthe1400Repro.PubSub,
  live_view: [signing_salt: "ab5EWuE1"]

# Configure Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
