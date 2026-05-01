function claude_code_install() {
    echo "🚀 开始安装 Claude Code..."
    npm install -g @anthropic-ai/claude-code
    echo "✅ Claude Code 安装完成"
}

function claude_code_native_install() {
    echo "🚀 开始安装 Claude Code [Native]..."
    curl -fsSL https://claude.ai/install.sh | bash
    echo "✅ Claude Code [Native] 安装完成"
}

function claude-yolo() {
    IS_SANDBOX=1 claude --dangerously-skip-permissions "$@"
}
