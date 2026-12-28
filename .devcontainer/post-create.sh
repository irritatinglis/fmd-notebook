#!/usr/bin/env bash
set -euo pipefail

echo "Starting post-create script for devcontainer..."

# Look for a PAT in the workspace .env or environment and authenticate gh non-interactively.
# Supported variable names (in order): GITHUB_TOKEN, GH_TOKEN, GH_PAT, PERSONAL_ACCESS_TOKEN
echo "Looking for a GitHub token in .env or environment variables (GITHUB_TOKEN/GH_TOKEN/GH_PAT/PERSONAL_ACCESS_TOKEN)..."

WORKSPACE_ENV="${PWD}/.env"
if [ -f "$WORKSPACE_ENV" ]; then
  # shellcheck disable=SC1090
  set -a
  # shellcheck disable=SC1090
  . "$WORKSPACE_ENV"
  set +a
fi

TOKEN="${GITHUB_TOKEN:-${GH_TOKEN:-${GH_PAT:-${PERSONAL_ACCESS_TOKEN:-}}}}"

if [ -n "$TOKEN" ]; then
  echo "Authenticating gh using token from .env/environment..."
  printf '%s' "$TOKEN" | gh auth login --with-token || true
  gh auth status || true
else
  echo "No token found in .env or environment variables (GITHUB_TOKEN/GH_TOKEN/GH_PAT/PERSONAL_ACCESS_TOKEN)."
  echo "Skipping gh auth login."
fi

echo "Running uv sync to install dependencies..."
uv sync

echo "Setting up virtual environment auto-activation for new terminals..."
# Get the path to the project root (where pyproject.toml is)
PROJECT_ROOT="$(pwd)"

# Add activation to .bashrc
if [ -f ~/.bashrc ]; then
  if ! grep -q "# uv venv activation" ~/.bashrc; then
    cat >> ~/.bashrc << EOF

# uv venv activation
if [ -f "$PROJECT_ROOT/.venv/bin/activate" ]; then
  source "$PROJECT_ROOT/.venv/bin/activate"
fi
EOF
  fi
fi

# Add activation to .zshrc
if [ -f ~/.zshrc ]; then
  if ! grep -q "# uv venv activation" ~/.zshrc; then
    cat >> ~/.zshrc << EOF

# uv venv activation
if [ -f "$PROJECT_ROOT/.venv/bin/activate" ]; then
  source "$PROJECT_ROOT/.venv/bin/activate"
fi
EOF
  fi
fi

echo "Post-create setup completed successfully!"
exit 0
