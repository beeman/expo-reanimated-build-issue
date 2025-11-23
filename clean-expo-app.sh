#!/bin/bash
set -euo pipefail

# Default app name
APP_NAME="app-$(date +%Y-%m-%d-%H-%M-%S)"
# Default package manager
PACKAGE_MANAGER="pnpm"

usage() {
  echo "Usage: $0 [-n <app-name>] [-p pnpm|bun|npm]"
  exit 1
}

while getopts "n:p:" opt; do
  case $opt in
    n)
      APP_NAME=$OPTARG
      ;;
    p)
      PACKAGE_MANAGER=$OPTARG
      ;;
    \?)
      usage
      ;;
  esac
done

# Set the command based on the package manager
CMD_INSTALL=""
CMD_BUILD=""
case $PACKAGE_MANAGER in
  pnpm)
    CMD_INSTALL="pnpm create expo-app@latest $APP_NAME"
    CMD_BUILD="pnpm expo run:android"
    ;;
  bun)
    CMD_INSTALL="bunx create-expo-app@latest $APP_NAME"
    CMD_BUILD="bun expo run:android"
    ;;
  npm)
    CMD_INSTALL="npx create-expo-app@latest $APP_NAME"
    CMD_BUILD="npm run android"
    ;;
  *)
    echo "Invalid package manager: $PACKAGE_MANAGER"
    usage
    ;;
esac

echo "App name        : $APP_NAME"
echo "Package manager : $PACKAGE_MANAGER"
echo "----------------------------------------"
echo "Running install command : '$CMD_INSTALL'"
echo "----------------------------------------"

eval "$CMD_INSTALL"

echo "----------------------------------------"
echo "Expo app created successfully!"
echo "----------------------------------------"
echo "Changing directory to '$APP_NAME'"
cd "$APP_NAME"
echo "----------------------------------------"
echo "Running build command : '$CMD_BUILD'"
echo "----------------------------------------"

eval "$CMD_BUILD"

echo "----------------------------------------"
echo "Build command finished."
