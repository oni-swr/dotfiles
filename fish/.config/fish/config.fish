if status is-interactive
  function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
		builtin cd -- "$cwd"
	end
	rm -f -- "$tmp"
   end  # Commands to run in interactive sessions can go here
end
set -gx EDITOR nvim
function fish_greeting
 #fastfetch
end
starship init fish | source


# opencode
fish_add_path /home/oni/.opencode/bin
