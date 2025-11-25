# github-cli


This repository contains a small GitHub CLI project. It currently includes a `Dockerfile` and an optional `.devcontainer` configuration for development.

## Prerequisites

- Docker (for building/running the container)
- VS Code is optional — the `.devcontainer` makes development easier but is not required.

## Build (Docker)

Build the image from the repository root:

```bash
docker build -t github-cli .
```

## Authenticate with GitHub CLI (share credentials)

To authenticate and save the GitHub CLI credentials on your host (so other containers can mount and reuse them), run the container and mount the `~/.config/gh` directory:

```bash
docker run --rm -it \
	-v ~/.config/gh:/root/.config/gh \
	github-cli gh auth login
```

This runs `gh auth login` inside the container and writes the credential/config files to your host's `~/.config/gh`. Other containers can then mount that same directory to reuse the login.

You can verify the authentication status with:

```bash
docker run --rm -it \
	-v ~/.config/gh:/root/.config/gh \
	github-cli gh auth status
```

## Notes about Dev Containers vs. Docker CLI

- Devcontainers (the `.devcontainer` used by VS Code) provide a development environment integrated with your editor. If you open a devcontainer and run `gh auth login` from the integrated terminal, the authentication flow can open a browser on your host and complete the OAuth/browser-based login seamlessly.
- When running `gh auth login` in a plain `docker run` shell, the container typically cannot open a browser on your host, so the interactive browser flow may not work. The `--login` flow may instead provide a device code or require non-browser steps.

Recommendation: If you want the browser-based login experience, open the repo in a devcontainer and run `gh auth login` from the VS Code terminal. If you prefer a quick, headless approach, run the `docker run -v ~/.config/gh:... gh auth login` command above and follow the provided instructions (or use device code flow).

## Development in VS Code (optional)

This repo contains a `.devcontainer` setup. To develop inside the container using VS Code:

1. Install the "Remote - Containers" (aka Dev Containers) extension in VS Code.
2. Open the repository in VS Code.
3. Run the command: **Remote-Containers: Reopen in Container**.

VS Code will build and open the development container using the configuration in `.devcontainer/devcontainer.json`.

## Contributing

Feel free to open issues or submit pull requests. If you want the README expanded with examples, usage docs, or contribution guidelines, tell me what to include and I'll update it.

## License

TBD
