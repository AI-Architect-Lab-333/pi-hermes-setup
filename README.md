# Pi Agent + Hermes: a controller/controlled setup (Mixture of Agents)

This repository documents my setup, inspired by **David Ondrej**'s recent videos:

- **Hermes Agent** running on a remote VPS
- **Pi Agent** running locally on Windows 11 Pro, supervising and driving Hermes through tmux + SSH

---

## Architecture

- **Hermes** → Ubuntu VPS (tmux session `hermes`)
- **Pi Agent** → Docker on Windows 11 Pro
- Connection: SSH with a dedicated key + Tailscale
- Mixture of Agents configured with a strong aggregator + several reference models

---

## Project structure (Windows)

```
C:\Agents
└── Pi-Agent/
    ├── Dockerfile
    ├── docker-compose.yml
    └── .env                 # ← never committed
```

---

## Main commands

### 1. Start Pi Agent (Windows)

```powershell
cd C:\Agents\Pi-Agent
docker compose down
docker compose up --build -d
docker compose exec pi-agent bash
```

Then, inside the container:

```bash
pi
```

### 2. On the VPS (Hermes)

```bash
tmux new -s hermes
hermes
```

### 3. Remote control (from Pi Agent)

```bash
# Read the current state
ssh -i ~/.ssh/pi_id_ed25519 user@vps-ip "tmux capture-pane -t hermes -p -S -300"

# Send a command
ssh -i ~/.ssh/pi_id_ed25519 user@vps-ip 'tmux send-keys -t hermes "your command" Enter'
```

---

## Mixture of Agents configuration

File on the VPS: `~/.hermes/config.yaml`

Recommended preset example:

```yaml
moa:
  default_preset: default
  presets:
    default:
      reference_models:
        - provider: xai-oauth
          model: grok-4
        - provider: openrouter
          model: google/gemini-2.5-pro
        - provider: openrouter
          model: deepseek/deepseek-r1
      aggregator:
        provider: anthropic
        model: claude-opus-4.8
      enabled: true
```

Enable it in Hermes:

```
/model moa:default
```

### Swapping models easily

You can edit the `default` preset at any time to:

- use cheaper open-source models (Qwen2.5, Deepseek R1, Llama-4, etc.)
- create several presets (`fast`, `creative`, `coding`, `cheap`)

The change is just a matter of editing `config.yaml` and re-running `/model moa:default`.

---

## Security

- Dedicated SSH key for Pi Agent
- `.env` never committed to GitHub
- API keys loaded through Docker environment variables
- Strict permissions on the SSH keys

---

## License

Unlicense — see the [LICENSE](LICENSE) file.

This document is placed in the public domain. The author declines all responsibility regarding the use of this content.

---

*Last updated: July 2026*
