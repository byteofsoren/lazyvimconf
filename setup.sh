#!/bin/bash

#========================================
# GLOBAL variable
NVIMDIR="${HOME}/.config/nvim"
NVIMPLUGINDIR="${NVIMDIR}/lua/plugins"
NVIMKEYBOARDDIR="${NVIMDIR}/lua/config/"
REPO="$(pwd)"
if [[ ! -e "$NVIMDIR" ]]; then
  echo "$NVIMDIR did not exist"
  exit 1
fi
if [[ ! -e "$NVIMPLUGINDIR" ]]; then
  echo "$NVIMPLUGINDIR did not exist"
  exit 1
fi
if [[ ! -e "$NVIMKEYBOARDDIR" ]]; then
  echo "$NVIMKEYBOARDDIR did not exist"
  exit 1
fi
echo "NVIMDIR=$NVIMDIR"
echo "NVIMPLUGINDIR=$NVIMPLUGINDIR"
echo "NVIMKEYBOARDDIR=$NVIMKEYBOARDDIR"
echo "REPO=$REPO"
#========================================

symlink_files() {
  # Plugins
  local condifdir="$1"
  local repodir="$2"
  echo "${repodir^} install"
  while IFS= read -r -d '' file; do
    #command ...
    fname=$(basename "$file")
    local target="${condifdir}/$fname"
    # echo "file=$file | fname=$fname"
    # echo "target=$target"
    if [[ -e "$target" && -L "$target" ]]; then
      echo "File Exists $target is a symlink"
      break
    elif [[ -e "$target" ]]; then
      echo "File Exists $target is not our file"
      break
    fi
    echo "Install plugin ->${target}<-"
    ln --symbolic "$file" "$target"
  done < <(find "$REPO/${repodir}" -type f -name "*.lua" -print0)

}

OPTIONS=$(getopt -o sR --long help -- "$@")
eval set -- "$OPTIONS"

while true; do
  case "$1" in
  -s)
    echo "Install"
    symlink_files "$NVIMPLUGINDIR" "plugins"
    symlink_files "$NVIMKEYBOARDDIR" "keyboard"
    ;;
  -R)
    echo "Remove installation"
    ;;
  --help)
    echo "Long option 2 with argument $2"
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
  shift
done
