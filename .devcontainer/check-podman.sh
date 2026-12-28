#!/bin/bash

# If already inside the devcontainer, don't try to manage the host Podman machine.
if [ -n "$DEVCONTAINER" ]; then
  echo "Already in devcontainer. Skipping Podman machine check."
  exit 0
fi

# Get the current machine state.
state=$(podman machine inspect --format '{{.State}}' 2>/dev/null)

if [ "$state" = "running" ]; then
  echo "Podman machine is already running."
else
  if [ -z "$state" ]; then
    echo "No Podman machine found."
    exit 1
  fi

  echo "Podman machine state: $state"
  echo "Starting Podman machine..."
  podman machine start

  # Verify that it actually started.
  state=$(podman machine inspect --format '{{.State}}' 2>/dev/null)

  if [ "$state" != "running" ]; then
    echo "ERROR: Podman machine failed to start. State: $state"
    exit 1
  fi

  echo "Podman machine is now running."
fi
