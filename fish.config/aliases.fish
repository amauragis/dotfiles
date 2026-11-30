# grrr
abbr -a cls -- 'clear'

# git stuff
abbr -a glog -- "git log --graph \
  --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' \
  --abbrev-commit \
  --date=relative"

abbr -a glogs -- "git log --graph \
  --pretty=format:'%C(red)%h%C(reset) %an: %s - %C(yellow)%d%C(reset) %C(green)(%cr)%C(reset)' \
  --abbrev-commit \
  --date=relative \
  --stat"

abbr -a gp -- 'git push origin HEAD'
abbr -a gc -- 'git commit'
abbr -a gcr -- 'git commit --amend --no-edit'
abbr -a gsu -- 'git submodule update --remote --merge'

# List so symbols
abbr -a sosym -- 'nm --demangle --dynamic --defined-only --extern-only'

# tree stuff
abbr -a dtree -- 'fd -td | tree --fromfile . --noreport -n'  # show non gitignored directories as a tree
abbr -a ftree -- 'fd | tree --fromfile . --noreport -n'      # tree, but filtered through fd's default filters

# fake dmesg
abbr -a klog -- 'journalctl -ko short-monotonic --no-hostname --pager-end'

# bash-style !! (expands to the previous command when you hit space/enter)
abbr -a !! --position anywhere --function last_history_item

alias gac 'git add -A; and git commit'
alias bbash 'set -x NO_FISH 1 && exec bash --login'
alias bsbash 'set -x NO_FISH 1 && bash --login'
