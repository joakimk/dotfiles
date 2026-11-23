# Interactive shells that aren't login shells (tmux, herdr, new terminal tabs on
# Linux) only read this file, so load the same setup as a login shell.
# bash_profile doesn't source this file, so there's no loop.
case $- in
  *i*) ;;
  *) return ;;
esac

[[ -f ~/.bash_profile ]] && source ~/.bash_profile
