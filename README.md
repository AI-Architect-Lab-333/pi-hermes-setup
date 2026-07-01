\# Pi Agent + Hermes : Setup Contrôleur / Contrôlé (Mixture of Agents)



Ce repository documente mon setup inspiré des vidéos récentes de \*\*David Ondrej\*\* :

\- \*\*Hermes Agent\*\* tournant sur un VPS distant

\- \*\*Pi Agent\*\* tournant localement sur Windows 11 Pro qui supervise et pilote Hermes via tmux + SSH



\---



\## Architecture



\- \*\*Hermes\*\* → VPS Ubuntu (session tmux `hermes`)

\- \*\*Pi Agent\*\* → Docker sur Windows 11 Pro

\- Connexion : SSH avec clé dédiée + Tailscale

\- Mixture of Agents configuré avec un aggregator puissant + plusieurs modèles de référence



\---



\## Structure du projet (Windows)

C:\\Agents

└── Pi-Agent/

├── Dockerfile

├── docker-compose.yml

└── .env                 # ← Jamais commité

text---



\## Commandes principales



\### 1. Démarrer Pi Agent (Windows)



```powershell

cd C:\\Agents\\Pi-Agent



docker compose down

docker compose up --build -d

docker compose exec pi-agent bash

Puis dans le container :

Bashpi

2\. Sur le VPS (Hermes)

Bashtmux new -s hermes

hermes

3\. Contrôle distant (depuis Pi Agent)

Bash# Lire l'état actuel

ssh -i \~/.ssh/pi\_id\_ed25519 user@vps-ip "tmux capture-pane -t hermes -p -S -300"



\# Envoyer une commande

ssh -i \~/.ssh/pi\_id\_ed25519 user@vps-ip 'tmux send-keys -t hermes "ta commande" Enter'



Configuration Mixture of Agents

Fichier sur le VPS : \~/.hermes/config.yaml

Exemple de preset recommandé :

YAMLmoa:

&#x20; default\_preset: default

&#x20; presets:

&#x20;   default:

&#x20;     reference\_models:

&#x20;       - provider: xai-oauth

&#x20;         model: grok-4

&#x20;       - provider: openrouter

&#x20;         model: google/gemini-2.5-pro

&#x20;       - provider: openrouter

&#x20;         model: deepseek/deepseek-r1

&#x20;     aggregator:

&#x20;       provider: anthropic

&#x20;       model: claude-opus-4.8

&#x20;     enabled: true

Activer dans Hermes :

text/model moa:default



Changer les modèles facilement

Tu peux modifier le preset default à tout moment pour :



Utiliser des modèles open-source moins chers (Qwen2.5, Deepseek R1, Llama-4, etc.)

Créer plusieurs presets (fast, creative, coding, cheap)



Le changement se fait simplement en éditant config.yaml et en relançant /model moa:default.



Sécurité



Clé SSH dédiée pour Pi Agent

.env jamais commité sur GitHub

Clés API chargées via variables d’environnement Docker

Permissions strictes sur les clés SSH





License

Unlicense — Voir le fichier LICENSE

Ce document est mis dans le domaine public. L’auteur décline toute responsabilité concernant l’utilisation de ce contenu.





Dernière mise à jour : Juillet 2026

