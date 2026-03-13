# drawio-container

Run [draw.io](https://www.drawio.com/) (diagrams.net) in a Podman container and open it in your browser. The container is managed by a user systemd service: it starts only when you launch the app and stops when your graphical session ends.

## What it does

- **On demand**: The draw.io container starts only when you run the launcher (desktop app or script). Nothing runs at login.
- **Session-scoped**: The container is run by a systemd user service that is tied to your graphical session. When you log out, the service is stopped and the container is shut down.
- **Local install**: Installation uses Ansible and installs into your user directory (`~/.local/bin`, `~/.local/share/applications`, `~/.config/systemd/user`, etc.). No root required.

## Requirements

- **Podman** (rootless)
- **Ansible** (for installation)
- A graphical session (for the desktop entry and for session-based shutdown)

## Installation

From the project directory:

```bash
ansible-playbook install.yml
```

This installs:

- `drawio-launch.sh` in `~/.local/bin`
- A desktop entry “draw.io (container)” in `~/.local/share/applications`
- Icons in `~/.local/share/icons/drawio-container`
- A systemd user unit `drawio-container.service` in `~/.config/systemd/user`

### Custom HTTPS port

The app is published on HTTPS port **8443** by default. To use another port (e.g. 9443):

```bash
ansible-playbook install.yml -e drawio_https_port=9443
```

The same port is used in the systemd service and in the launcher (browser URL).

## Usage

- **From the app menu**: Run “draw.io (container)”. The service starts (if needed), the script waits for the app to be ready, then opens `https://localhost:8443` (or your chosen port) in your default browser.
- **From the command line**: Run `drawio-launch.sh` (if `~/.local/bin` is in your `PATH`).

The container runs until you log out of your graphical session (or you stop it manually with `systemctl --user stop drawio-container`).

## Manual control

- **Stop the container**: `systemctl --user stop drawio-container`
- **Check status**: `systemctl --user status drawio-container`

## Icons

The icons in `icons/` are from the [jgraph/drawio-desktop](https://github.com/jgraph/drawio-desktop) repository (Apache License 2.0). They are distributable under that license. The draw.io name and logo are trademarks; they are used here only to identify the application. See [NOTICE](NOTICE) for attribution.

## License

Apache License 2.0. See [LICENSE](LICENSE).
