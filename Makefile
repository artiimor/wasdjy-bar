.PHONY: up on off sync

# Run the quickshell of this repo, in foreground
up:
	@COLORSCHEMES_DIR=$$HOME/.config/themes/current qs -p .

# Start the installed quickshell (~/.config/quickshell) of wasdjy, as a daemon
on:
	@qs kill >/dev/null 2>&1 || true
	@setsid -f qs >/dev/null 2>&1 < /dev/null

# Kill the running quickshell
off:
	@qs kill >/dev/null 2>&1 && echo "quickshell off" || echo "quickshell was not running"

# Pull the bar repo in wasdjy and copy it to ~/.config/quickshell
sync:
	wasdjy-bar-sync
