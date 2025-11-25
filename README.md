# github-cli

This repository contains a small GitHub CLI project. It currently includes a `Dockerfile` and a `.devcontainer` configuration for development in VS Code.

## Prerequisites

- Docker (for building/running the container)
- Visual Studio Code with the "Remote - Containers" extension (optional, for using `.devcontainer`)

## Build (Docker)

Build the image from the repository root:

```bash
docker build -t github-cli .
```

Run a container from the image interactively:

```bash
docker run --rm -it github-cli /bin/sh
```

Adjust the command as needed for your project (e.g., run the CLI binary or start a dev server).

## Development in VS Code

This repo contains a `.devcontainer` setup. To develop inside the container:

1. Install the "Remote - Containers" extension in VS Code.
2. Open the repository in VS Code.
3. Run the command: **Remote-Containers: Reopen in Container**.

VS Code will build and open the development container using the configuration in `.devcontainer/devcontainer.json`.

## Contributing

Feel free to open issues or submit pull requests. If you want the README expanded with examples, usage docs, or contribution guidelines, tell me what to include and I'll update it.

## License

TBD
