# Vela

## Development Setup

### Option 1: Docker (Recommended for Quick Start)

The easiest way to get started with local development:

```bash
# Start all services (PostgreSQL + Phoenix app)
docker-compose up

# Or run in detached mode
docker-compose up -d

# View logs
docker-compose logs -f web

# Stop services
docker-compose down

# Stop and remove volumes (clean slate)
docker-compose down -v
```

The application will be available at [`localhost:4000`](http://localhost:4000).

To run commands inside the container:

```bash
# Run mix commands
docker-compose exec web mix ecto.migrate

# Access IEx shell
docker-compose exec web iex -S mix

# Run tests
docker-compose exec web mix test
```

### Option 2: Local Installation

To start your Phoenix server locally:

* Run `mix setup` to install and setup dependencies
* Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://hexdocs.pm/phoenix/overview.html
* Docs: https://hexdocs.pm/phoenix
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix
