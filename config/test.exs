import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :absinthe_1400_repro, Absinthe1400ReproWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "NFiGIx6Y+3/77IyNVhrq29tlouk0ll0aZ5xc80ZMzjRMpQOnwhIhJEGl3/i5sur7",
  server: false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Sort query params output of verified routes for robust url comparisons
config :phoenix,
  sort_verified_routes_query_params: true
