function fish_greeting
	try pfetch
end
set -g fish_key_bindings fish_default_key_bindings
set -gx nvm_default_version system
fish_config theme choose Catppuccin-Macchiato

import_aliases ~/.config/shell/aliasrc.sh
import_aliases ~/.config/shell/arch.sh pacman
import_aliases ~/.config/shell/ubuntu.sh apt
for i in ~/.config/shell/*.fish; source $i; end

vbind "!!" 'commandline -t \$history[1]'
vbind '$?' 'commandline -t \$status'
vbind "!*" "commandline -t -- (string join ' ' (string split ' ' $history[1])[2..-1])"
vbind '!$' "commandline -f history-token-search-backward"

try fzf                 --fish | source
try zoxide   init --cmd=d fish | source
try starship init         fish | source
try direnv   hook         fish | source

source ~/.lconfig/config.fish 2>/dev/null
