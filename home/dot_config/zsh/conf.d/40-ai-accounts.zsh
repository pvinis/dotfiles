# feature: ai-accounts. one claude config dir per account.
claude-p()  { CLAUDE_CONFIG_DIR="$HOME/.claude-personal"   command claude "$@"; }  # personal
claude-ls() { CLAUDE_CONFIG_DIR="$HOME/.claude-leanscaper" command claude "$@"; }  # leanscaper
