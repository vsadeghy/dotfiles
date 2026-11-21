function qf -a row -a col -d "Quickfix"
	contains -- -r $argv && nvim -q- -c ":copen" && return
	test -z "$row" && set row 1
	test -z "$col" && set col 1
	sed "s#\$#:$row:$col: #"| nvim -q- -c":copen"
end
complete -c qf -d raw -s r -a row -a col
