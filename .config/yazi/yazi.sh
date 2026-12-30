# Compatible with the zsh config that sources this file.
# Based on: https://yazi-rs.github.io/docs/quick-start/#shell-wrapper
yazi() {
	local tmp cwd
	tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"

	if [ -s "$tmp" ]; then
		cwd="$(cat -- "$tmp")"
		if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && [ -d "$cwd" ]; then
			builtin cd -- "$cwd" || return
		fi
	fi

	command rm -f -- "$tmp"
}
