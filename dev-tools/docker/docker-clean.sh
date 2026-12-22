#!/bin/bash
# Clean up Docker resources with interactive dialogs.

set -euo pipefail

DOCKER_START_TIMEOUT=120

ensure_stdin_tty() {
  exec 0</dev/tty
}

require_docker_cli() {
  if ! command -v docker >/dev/null 2>&1; then
    echo "Docker CLI is not installed or not in PATH."
    exit 1
  fi
}

ensure_docker_running() {
  if docker info >/dev/null 2>&1; then
    echo "Docker is already running."
    return
  fi

  echo "Docker is not running. Starting Docker..."
  if command -v open >/dev/null 2>&1; then
    open --background -a Docker
  else
    echo "Unable to auto-start Docker on this system."
    exit 1
  fi

  local elapsed=0
  while ! docker info >/dev/null 2>&1; do
    if [ "$elapsed" -ge "$DOCKER_START_TIMEOUT" ]; then
      echo "Docker did not become ready within ${DOCKER_START_TIMEOUT}s."
      exit 1
    fi
    echo "Waiting for Docker to start... (${elapsed}s/${DOCKER_START_TIMEOUT}s)"
    sleep 2
    elapsed=$((elapsed + 2))
  done
  echo "Docker has started."
}

print_docker_summary() {
  echo
  echo "Complete list of Docker entries:"
  docker images -a
  docker ps -a
  docker volume ls -f dangling=true
  docker volume ls
}

remove_containers_if_any() {
  local container_ids
  container_ids="$(docker ps -aq)"
  if [ -n "$container_ids" ]; then
    docker stop $container_ids
    docker rm $container_ids
    echo "Stopped and removed containers."
  else
    echo "No containers to stop or remove."
  fi
}

remove_images_if_any() {
  local image_ids
  image_ids="$(docker images -aq)"
  if [ -n "$image_ids" ]; then
    docker rmi $image_ids
    echo "Removed local Docker images."
  else
    echo "No local Docker images to remove."
  fi
}

remove_build_history_if_any() {
  if ! docker buildx ls >/dev/null 2>&1; then
    echo "docker buildx is not available. Skipping build history removal."
    return
  fi

  local build_ids

  build_ids="$(docker buildx history ls --format '{{.ID}}' 2>/dev/null || true)"
  if [ -z "$build_ids" ]; then
    echo "No Docker build history entries to remove."
    return
  fi

  while IFS= read -r build_id; do
    [ -z "$build_id" ] && continue
    docker buildx history rm "$build_id" >/dev/null
  done <<< "$build_ids"

  echo "Removed Docker build history entries."
}

cleanup_build_artifacts_dialog() {
  echo
  echo "Docker build cleanup options:"
  echo "1) Remove build cache only"
  echo "2) Remove local images"
  echo "3) Remove both build cache and local images"
  echo "4) Skip build cleanup"
  read -r -p "Choose an option [1-4]: " build_choice

  case "$build_choice" in
    1)
      docker builder prune -a -f
      remove_build_history_if_any
      echo "Removed Docker build cache."
      ;;
    2)
      remove_images_if_any
      ;;
    3)
      docker builder prune -a -f
      remove_build_history_if_any
      remove_images_if_any
      ;;
    4)
      echo "Skipped Docker build cleanup."
      ;;
    *)
      echo "Invalid choice. Skipping Docker build cleanup."
      ;;
  esac
}

full_cleanup_dialog() {
  echo
  echo "===== WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! ======"
  echo "Enter 'YES' if you want to remove everything from Docker"
  echo "All networks, all volumes, all images and all build cache"
  read -r -t 15 answer || answer=""

  if [[ "$answer" == [Yy][Ee][Ss] ]]; then
    remove_containers_if_any
    docker image prune -a -f
    remove_build_history_if_any
    remove_images_if_any
    docker system prune -a --volumes -f
    echo "Removed stopped containers, networks, volumes, images, and build cache."
  else
    echo
    echo "Skipped full Docker clean-up."
    echo "Some resources may still be present."
    echo
  fi
}

cleanup_volumes_dialog() {
  echo "Check for non-deleted volumes:"
  docker volume ls
  read -r -p "Do you want to delete all listed volumes? (y/n): " choice
  case "$choice" in
    y|Y)
      local volume_ids
      volume_ids="$(docker volume ls -q)"
      if [ -n "$volume_ids" ]; then
        docker volume rm $volume_ids
        echo "Deleted all listed volumes."
      else
        echo "No volumes to delete."
      fi
      ;;
    n|N)
      echo "Exiting without deleting volumes."
      ;;
    *)
      echo "Invalid choice. Exiting without deleting volumes."
      ;;
  esac
}

main() {
  ensure_stdin_tty
  require_docker_cli
  ensure_docker_running
  print_docker_summary
  cleanup_build_artifacts_dialog
  full_cleanup_dialog
  cleanup_volumes_dialog
}

main
