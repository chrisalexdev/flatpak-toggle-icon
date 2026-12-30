#!/bin/sh
APP_ID="${FLATPAK_ID:?FLATPAK_ID is not set}"
SRC_DIR="/app/share/icons/hicolor/scalable/apps"
THEME_DIR="$HOME/.local/share/icons/hicolor"
ICON_DIR="$THEME_DIR/scalable/apps"
TARGET="$ICON_DIR/${APP_ID}.svg"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE_FILE="$CONFIG_DIR/flatpak-toggle-icon"

mkdir -p "$ICON_DIR" "$CONFIG_DIR"

# Refuse to overwrite if TARGET is unexpectedly a symlink
if [ -L "$TARGET" ]; then
    echo "Error: Refusing to overwrite symlink at $TARGET" >&2
    exit 1
fi

# Install default icon if it doesn't exist yet
if [ ! -s "$TARGET" ] && [ -r "$SRC_DIR/${APP_ID}.svg" ] && [ -w "$ICON_DIR" ]; then
    cp -- "$SRC_DIR/${APP_ID}.svg" "$TARGET"
    rm -f "$THEME_DIR/icon-theme.cache"
    touch "$ICON_DIR" "$THEME_DIR"
fi

if [ "$1" = "--toggle-icon" ]; then
    CURRENT=$(cat "$STATE_FILE" 2>/dev/null || echo "default")

    if [ "$CURRENT" = "default" ]; then
        NEXT_SRC="$SRC_DIR/${APP_ID}-classic.svg"
        NEXT_STATE="classic"
    else
        NEXT_SRC="$SRC_DIR/${APP_ID}.svg"
        NEXT_STATE="default"
    fi

    if [ ! -r "$NEXT_SRC" ] || [ ! -w "$ICON_DIR" ]; then
        echo "Error: Cannot read source icon or write to $ICON_DIR" >&2
        exit 1
    fi

    # Atomic replacement scoped to $APP_ID
    TMP_FILE=$(mktemp "$ICON_DIR/.${APP_ID}-toggle-XXXXXX") || exit 1
    trap 'rm -f "$TMP_FILE"' EXIT

    cp -- "$NEXT_SRC" "$TMP_FILE"
    mv -f -- "$TMP_FILE" "$TARGET"
    trap - EXIT

    printf '%s\n' "$NEXT_STATE" > "$STATE_FILE"
    echo "Switched to $NEXT_STATE icon."

    # Remove incomplete cache so KDE/GNOME don't revert the icon after 5s
    rm -f "$THEME_DIR/icon-theme.cache"
    touch "$ICON_DIR" "$THEME_DIR"

    exit 0
fi#!/bin/sh

APP_ID="${FLATPAK_ID:?FLATPAK_ID is not set}"
SRC_DIR="/app/share/icons/hicolor/scalable/apps"
THEME_DIR="$HOME/.local/share/icons/hicolor"
ICON_DIR="$THEME_DIR/scalable/apps"
TARGET="$ICON_DIR/${APP_ID}.svg"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE_FILE="$CONFIG_DIR/flatpak-toggle-icon"

mkdir -p "$ICON_DIR" "$CONFIG_DIR"

if [ -L "$TARGET" ]; then
    echo "Error: Refusing to overwrite symlink at $TARGET" >&2
    exit 1
fi

if [ ! -s "$TARGET" ] && [ -r "$SRC_DIR/${APP_ID}.svg" ] && [ -w "$ICON_DIR" ]; then
    cp -- "$SRC_DIR/${APP_ID}.svg" "$TARGET"
    rm -f "$THEME_DIR/icon-theme.cache"
    touch "$ICON_DIR" "$THEME_DIR"
fi

if [ "$1" = "--toggle-icon" ]; then
    CURRENT=$(cat "$STATE_FILE" 2>/dev/null || echo "default")

    if [ "$CURRENT" = "default" ]; then
        NEXT_SRC="$SRC_DIR/${APP_ID}-classic.svg"
        NEXT_STATE="classic"
    else
        NEXT_SRC="$SRC_DIR/${APP_ID}.svg"
        NEXT_STATE="default"
    fi

    if [ ! -r "$NEXT_SRC" ] || [ ! -w "$ICON_DIR" ]; then
        echo "Error: Cannot read source icon or write to $ICON_DIR" >&2
        exit 1
    fi

    TMP_FILE=$(mktemp "$ICON_DIR/.${APP_ID}-toggle-XXXXXX") || exit 1
    trap 'rm -f "$TMP_FILE"' EXIT

    cp -- "$NEXT_SRC" "$TMP_FILE"
    mv -f -- "$TMP_FILE" "$TARGET"
    trap - EXIT

    printf '%s\n' "$NEXT_STATE" > "$STATE_FILE"
    echo "Switched to $NEXT_STATE icon."

    rm -f "$THEME_DIR/icon-theme.cache"
    touch "$ICON_DIR" "$THEME_DIR"

    exit 0
fi
APP_ID="${FLATPAK_ID:?FLATPAK_ID is not set}"
SRC_DIR="/app/share/icons/hicolor/scalable/apps"
THEME_DIR="$HOME/.local/share/icons/hicolor"
ICON_DIR="$THEME_DIR/scalable/apps"
TARGET="$ICON_DIR/${APP_ID}.svg"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE_FILE="$CONFIG_DIR/flatpak-toggle-icon"

mkdir -p "$ICON_DIR" "$CONFIG_DIR"

# Refuse to overwrite if TARGET is unexpectedly a symlink
if [ -L "$TARGET" ]; then
    echo "Error: Refusing to overwrite symlink at $TARGET" >&2
    exit 1
fi

# Install default icon if it doesn't exist yet
if [ ! -s "$TARGET" ] && [ -r "$SRC_DIR/${APP_ID}.svg" ] && [ -w "$ICON_DIR" ]; then
    cp -- "$SRC_DIR/${APP_ID}.svg" "$TARGET"
    rm -f "$THEME_DIR/icon-theme.cache"
    touch "$ICON_DIR" "$THEME_DIR"
fi

if [ "$1" = "--toggle-icon" ]; then
    CURRENT=$(cat "$STATE_FILE" 2>/dev/null || echo "default")

    if [ "$CURRENT" = "default" ]; then
        NEXT_SRC="$SRC_DIR/${APP_ID}-classic.svg"
        NEXT_STATE="classic"
    else
        NEXT_SRC="$SRC_DIR/${APP_ID}.svg"
        NEXT_STATE="default"
    fi

    if [ ! -r "$NEXT_SRC" ] || [ ! -w "$ICON_DIR" ]; then
        echo "Error: Cannot read source icon or write to $ICON_DIR" >&2
        exit 1
    fi

    # Atomic replacement scoped to $APP_ID
    TMP_FILE=$(mktemp "$ICON_DIR/.${APP_ID}-toggle-XXXXXX") || exit 1
    trap 'rm -f "$TMP_FILE"' EXIT

    cp -- "$NEXT_SRC" "$TMP_FILE"
    mv -f -- "$TMP_FILE" "$TARGET"
    trap - EXIT

    printf '%s\n' "$NEXT_STATE" > "$STATE_FILE"
    echo "Switched to $NEXT_STATE icon."

    # Remove incomplete cache so KDE/GNOME don't revert the icon after 5s
    rm -f "$THEME_DIR/icon-theme.cache"
    touch "$ICON_DIR" "$THEME_DIR"

    exit 0
fi
