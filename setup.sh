#!/bin/bash
#========================================
# Globlas
#========================================
NEOVIMDIR="$HOME/.config/nvim"
NEOVIMREPO="$(pwd)/nvim-conf"

#========================================

#========================================
# Install neovim
#========================================
install_lazy() {

  echo "Start installing"
  if [[ -e "$NEOVIMDIR" && -L "$NEOVIMDIR" ]]; then
    echo "Our lazy is installed do nothing!"
    return 0
  elif [[ -e "$NEOVIMDIR" && ! -L "$NEOVIMDIR" ]]; then
    echo "The $NEOVIMDIR existed and was not a symlink"
    echo "Remove {$NEOVIMDIR}?"
    while true; do
      local ans
      read -r -n 1 -p "Remove Yes/no: "
      if [[ "$ans" == "Y" || "$ans" == "y" ]]; then
        echo "Removing the $NEOVIMDIR!"
        rm -rf "$NEOVIMDIR"
      elif [[ "$ans" == "N" || "$ans" == "n" ]]; then
        echo "Did not remove the $NEOVIMDIR"
        echo "Exiting"
        return 1
      else
        echo "Did not understand command Y/n only."
        continue
      fi
    done
  elif [[ ! -e "$NEOVIMDIR" && -L "$NEOVIMDIR" ]]; then
    echo "Do not exist but it is a symlink"
    return 1
  fi
  echo "Installing"
  ## Install here
  ln -s "$NEOVIMREPO" "$NEOVIMDIR"
  if [[ -e "$NEOVIMDIR" && -L "$NEOVIMDIR" ]]; then
    echo "Done!"
  else
    echo "ERROR: Something went wrong. Symlink was not produced"
  fi
}

remove_lazy() {
  # Removing lazy
  echo "Start removing the Lazy"
  if [[ -e "$NEOVIMDIR" && -L "$NEOVIMDIR" ]]; then
    echo "Remove"
    unlink "$NEOVIMDIR"
  else
    echo "Error"
    return 1
  fi
}

show_help() {
  echo "Install LazyVim"
  echo "  -s Install the neovim dir so that,"
  echo "     ~/.config/nvim points to ./vim-conf"
  echo "  -R Remove the ~/.config/nvim"
  echo "  -h Show this help"
  echo "  --help Show this help"
}

OPTIONS=$(getopt -o hsR --long help -- "$@")
eval set -- "$OPTIONS"

while true; do
  case "$1" in
  -s)
    install_lazy
    shift
    ;;
  -R)
    remove_lazy
    shift
    ;;
  -h)
    show_help
    shift
    ;;
  --help)
    show_help
    shift
    ;;
  --)
    shift
    break
    ;;
  *)
    echo "Invalid option"
    exit 1
    ;;
  esac
done
