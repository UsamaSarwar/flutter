#!/bin/bash

# AI Agents: Dart and Flutter MCP server, agent skills and rules
# Follows the official setup at https://docs.flutter.dev/ai/get-started

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'

RULES_URL="https://raw.githubusercontent.com/flutter/agent-plugins/main/rules"
FLUTTER_SKILLS="flutter/agent-plugins"
DART_SKILLS="dart-lang/skills"

# Check if we're in a Dart or Flutter project
check_project() {
    if [ ! -f "pubspec.yaml" ]; then
        echo -e "${RED}❌ Error: Run this from your project root (pubspec.yaml not found)${NC}"
        exit 1
    fi
}

has() { command -v "$1" >/dev/null 2>&1; }

need_npx() {
    if ! has npx; then
        echo -e "${RED}❌ npx not found. Install Node.js from https://nodejs.org first.${NC}"
        return 1
    fi
}

# Show AI menu
show_ai_menu() {
    echo -e "${CYAN}🤖 AI Agents: Dart and Flutter MCP and Skills${NC}"
    echo ""
    echo -e "${GREEN} 1.${NC} Check AI Readiness"
    echo -e "${GREEN} 2.${NC} Add Dart and Flutter MCP Server (Claude Code, Cursor, VS Code, Gemini)"
    echo -e "${GREEN} 3.${NC} Install Flutter Agent Skills"
    echo -e "${GREEN} 4.${NC} Install Dart Agent Skills"
    echo -e "${GREEN} 5.${NC} Install Skills From Your Dependencies"
    echo -e "${GREEN} 6.${NC} Update Installed Skills"
    echo -e "${GREEN} 7.${NC} Add Hot Reload Rule"
    echo -e "${GREEN} 8.${NC} Install Official Agent Plugin (Claude Code, Codex, Antigravity)"
    echo -e "${GREEN} 9.${NC} Set Up Everything"
    echo ""
    read -p "$(echo -e "${YELLOW}Enter your choice (1-9): ${NC}")" choice

    case $choice in
        1) check_ai ;;
        2) add_mcp ;;
        3) flutter_skills ;;
        4) dart_skills ;;
        5) package_skills ;;
        6) update_skills ;;
        7) add_rules ;;
        8) install_plugin ;;
        9) setup_all ;;
        *) echo -e "${RED}❌ Invalid choice${NC}" ;;
    esac
}

# Readiness: SDK, MCP server, Node and installed skills
check_ai() {
    echo -e "${YELLOW}🔍 Checking AI readiness...${NC}"
    echo ""
    if has dart; then
        echo -e "${GREEN}✔${NC} $(dart --version 2>&1 | head -1)"
        if dart mcp-server --help >/dev/null 2>&1; then
            echo -e "${GREEN}✔${NC} Dart and Flutter MCP server available (dart mcp-server)"
        else
            echo -e "${RED}✘${NC} dart mcp-server not found. Upgrade to Dart 3.9 or later: flutter upgrade"
        fi
    else
        echo -e "${RED}✘${NC} Dart SDK not found on PATH"
    fi
    if has npx; then
        echo -e "${GREEN}✔${NC} Node $(node --version) and npx (for agent skills)"
    else
        echo -e "${YELLOW}○${NC} npx not found (needed for npx skills). Install Node.js."
    fi
    for cli in claude codex agy gemini cursor; do
        has "$cli" && echo -e "${GREEN}✔${NC} $cli CLI found"
    done
    echo ""
    dart run cmd:ai status
}

# MCP server config for one client or all
add_mcp() {
    local client="${1:-}"
    if [ -z "$client" ]; then
        echo -e "${CYAN}Which agent?${NC}"
        echo -e "${GREEN}1.${NC} Claude Code (.mcp.json)"
        echo -e "${GREEN}2.${NC} Cursor (.cursor/mcp.json)"
        echo -e "${GREEN}3.${NC} VS Code / GitHub Copilot (.vscode/mcp.json)"
        echo -e "${GREEN}4.${NC} Gemini CLI (.gemini/settings.json)"
        echo -e "${GREEN}5.${NC} All of them"
        read -p "$(echo -e "${YELLOW}Enter your choice (1-5): ${NC}")" pick
        case $pick in
            1) client="claude" ;;
            2) client="cursor" ;;
            3) client="vscode" ;;
            4) client="gemini" ;;
            *) client="all" ;;
        esac
    fi
    echo -e "${YELLOW}🔌 Adding the Dart and Flutter MCP server...${NC}"
    dart run cmd:ai mcp "$client"
}

flutter_skills() {
    need_npx || return 1
    echo -e "${YELLOW}📚 Installing Flutter agent skills from ${FLUTTER_SKILLS}...${NC}"
    npx skills add "$FLUTTER_SKILLS" --skill '*' --agent universal --yes &&
        echo -e "${GREEN}✅ Flutter skills installed in .agents/skills${NC}"
}

dart_skills() {
    need_npx || return 1
    echo -e "${YELLOW}📚 Installing Dart agent skills from ${DART_SKILLS}...${NC}"
    npx skills add "$DART_SKILLS" --skill '*' --agent universal --yes &&
        echo -e "${GREEN}✅ Dart skills installed in .agents/skills${NC}"
}

# Skills shipped by pub packages you depend on (cmd ships its own)
package_skills() {
    echo -e "${YELLOW}📦 Installing skills from your pubspec dependencies...${NC}"
    dart run skills@ get --all &&
        echo -e "${GREEN}✅ Package skills installed${NC}"
}

update_skills() {
    need_npx || return 1
    echo -e "${YELLOW}🔄 Updating agent skills...${NC}"
    npx skills update
    dart run skills@ get --all
    echo -e "${GREEN}✅ Skills updated${NC}"
}

# Official rule: hot reload after editing lib/**/*.dart
add_rules() {
    local target="${1:-}"
    if [ -z "$target" ]; then
        echo -e "${CYAN}Which agent?${NC}"
        echo -e "${GREEN}1.${NC} Claude Code (CLAUDE.md)"
        echo -e "${GREEN}2.${NC} Cursor (.cursor/rules)"
        echo -e "${GREEN}3.${NC} GitHub Copilot (.github/copilot-instructions.md)"
        echo -e "${GREEN}4.${NC} Codex and other agents (.agent/rules)"
        read -p "$(echo -e "${YELLOW}Enter your choice (1-4): ${NC}")" pick
        case $pick in
            1) target="claude" ;;
            2) target="cursor" ;;
            3) target="copilot" ;;
            *) target="agents" ;;
        esac
    fi
    echo -e "${YELLOW}📏 Adding the Flutter hot reload rule...${NC}"
    case $target in
        cursor)
            mkdir -p .cursor/rules
            curl -fsSL "$RULES_URL/flutter-hot-reload.mdc" -o .cursor/rules/flutter-hot-reload.mdc &&
                echo -e "${GREEN}✅ .cursor/rules/flutter-hot-reload.mdc${NC}"
            ;;
        agents)
            mkdir -p .agent/rules
            curl -fsSL "$RULES_URL/flutter-hot-reload.md" -o .agent/rules/flutter-hot-reload.md &&
                echo -e "${GREEN}✅ .agent/rules/flutter-hot-reload.md${NC}"
            ;;
        claude | copilot)
            local file="CLAUDE.md"
            [ "$target" = "copilot" ] && file=".github/copilot-instructions.md"
            if [ -f "$file" ] && grep -q "Proactive Flutter Hot Reload Rule" "$file"; then
                echo -e "${GREEN}✔ $file already has the hot reload rule${NC}"
                return 0
            fi
            local rule
            rule="$(curl -fsSL "$RULES_URL/flutter-hot-reload.md")" || {
                echo -e "${RED}❌ Could not download the rule${NC}"
                return 1
            }
            mkdir -p "$(dirname "$file")"
            # Drop the YAML front matter, keep the instructions
            printf '\n%s\n' "$(printf '%s\n' "$rule" | awk 'BEGIN{f=0} /^---$/{f++; next} f>=2')" >>"$file"
            echo -e "${GREEN}✅ Added to $file${NC}"
            ;;
    esac
}

# Official plugins bundle skills, rules and the MCP server
install_plugin() {
    echo -e "${CYAN}Which agent?${NC}"
    echo -e "${GREEN}1.${NC} Claude Code"
    echo -e "${GREEN}2.${NC} Codex"
    echo -e "${GREEN}3.${NC} Antigravity CLI"
    echo -e "${GREEN}4.${NC} Cursor"
    read -p "$(echo -e "${YELLOW}Enter your choice (1-4): ${NC}")" pick
    case $pick in
        1) plugin_claude ;;
        2) plugin_codex ;;
        3) plugin_antigravity ;;
        4) echo -e "${WHITE}In a Cursor chat, run: ${CYAN}/add-plugin dart-flutter${NC}" ;;
    esac
}

plugin_claude() {
    has claude || { echo -e "${RED}❌ claude CLI not found${NC}"; return 1; }
    claude plugin install dart-and-flutter@anthropic-plugin-directory &&
        echo -e "${GREEN}✅ Dart and Flutter plugin installed for Claude Code${NC}"
}

plugin_codex() {
    has codex || { echo -e "${RED}❌ codex CLI not found${NC}"; return 1; }
    codex plugin marketplace add flutter/agent-plugins
    codex plugin add dart-flutter@dart-flutter &&
        echo -e "${GREEN}✅ Dart and Flutter plugin installed for Codex${NC}"
}

plugin_antigravity() {
    has agy || { echo -e "${RED}❌ agy CLI not found${NC}"; return 1; }
    agy plugin install flutter@antigravity-plugins-official &&
        echo -e "${GREEN}✅ Dart and Flutter plugin installed for Antigravity${NC}"
}

# MCP for every client, all skills and the rule for agents that read .agent/rules
setup_all() {
    add_mcp all
    flutter_skills
    dart_skills
    package_skills
    add_rules agents
    echo ""
    echo -e "${GREEN}🎉 Done. Restart your agent, then ask it:${NC}"
    echo -e "${WHITE}   Summarize the Dart and Flutter tools and skills available in this project.${NC}"
}

# Main execution
main() {
    check_project

    case ${1:-"menu"} in
        "check") check_ai ;;
        "mcp") add_mcp "${2:-all}" ;;
        "flutter-skills") flutter_skills ;;
        "dart-skills") dart_skills ;;
        "skills") flutter_skills && dart_skills ;;
        "package-skills") package_skills ;;
        "update") update_skills ;;
        "rules") add_rules "${2:-agents}" ;;
        "plugin-claude") plugin_claude ;;
        "plugin-codex") plugin_codex ;;
        "plugin-antigravity") plugin_antigravity ;;
        "all") setup_all ;;
        *) show_ai_menu ;;
    esac
}

main "$@"
