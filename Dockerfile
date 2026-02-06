# Base image with Elixir and Erlang
FROM hexpm/elixir:1.15.8-erlang-26.2.5.3-debian-bookworm-20240904-slim AS base

# Install build dependencies
RUN apt-get update -y && apt-get install -y \
    build-essential \
    git \
    curl \
    inotify-tools \
    postgresql-client \
    && apt-get clean && rm -f /var/lib/apt/lists/*_*

# Set working directory
WORKDIR /app

# Install hex and rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Development stage
FROM base AS dev

# Copy mix files and download dependencies
COPY mix.exs mix.lock ./
RUN mix deps.get

# Copy configuration files
COPY config config

# Copy the rest of the application
COPY . .

# Compile dependencies
RUN mix deps.compile

# Expose Phoenix port
EXPOSE 4000

# Start the Phoenix server
CMD ["sh", "-c", "mix ecto.create && mix ecto.migrate && mix phx.server"]
