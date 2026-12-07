#!/usr/bin/env bash
set -euo pipefail

sudo snap install blender --classic

pipx install --force mcp-for-blender
MCP_BIN="$HOME/.local/bin/mcp-for-blender"

BLENDER_VERSION="$(blender --version | grep -oP '^Blender \K[0-9]+\.[0-9]+')"
ADDONS_DIR="$HOME/.config/blender/$BLENDER_VERSION/scripts/addons"

"$MCP_BIN" install-addon --addons-dir "$ADDONS_DIR"

blender --background --python-expr "
import addon_utils, bpy
addon_utils.enable('blender_mcp', default_set=True)
bpy.ops.wm.save_userpref()
"

SKILL_SRC="$HOME/.dotfiles/private/skills/blender"

for CONFIG_DIR in "$HOME/.claude" "$HOME/.claude-personal"; do
    if [[ -d "$SKILL_SRC" ]]; then
        mkdir -p "$CONFIG_DIR/skills"
        ln -sfn "$SKILL_SRC" "$CONFIG_DIR/skills/blender"
    fi

    if command -v claude >/dev/null; then
        CLAUDE_CONFIG_DIR="$CONFIG_DIR" claude mcp remove --scope user blender >/dev/null 2>&1 || true
        CLAUDE_CONFIG_DIR="$CONFIG_DIR" claude mcp add --scope user blender "$MCP_BIN"
    fi
done

