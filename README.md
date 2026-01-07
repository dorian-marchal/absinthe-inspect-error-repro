# Absinthe Issue #1403 Reproduction

Reproduction repo for https://github.com/absinthe-graphql/absinthe/pull/1403

## The Issue

When inspecting an Absinthe Blueprint struct (e.g., in IEx or when an error occurs),
the Inspect protocol tries to render it as SDL. The SDL renderer crashes when it
encounters `nil` values, leading to an `Inspect.Error` with "Unexpected nil".

## Reproduction Steps

1. Ensure you are using Elixir 1.19.3 and Erlang 28, run:

```bash
elixir --version
Elixir 1.19.3 (compiled with Erlang/OTP 28)
```

2. Install dependencies:

```bash
mix deps.get
```

3. Start the server:

```bash
mix phx.server
```

4. Hit the endpoint with a query that will trigger the resolver error:

http://127.0.0.1:4000/api/graphql?query=%7B%20foo(bar%3A%20%22test%22)%20%7D

You'll see an `#Inspect.Error<...>` with a stacktrace pointing to `Absinthe.Schema.Notation.SDL.Render.render/2`.

## Expected Output

The Blueprint struct should be inspectable without errors.
