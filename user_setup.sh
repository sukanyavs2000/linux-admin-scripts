#!/bin/bash
# Script Name: user_setup.sh
# Description: Automates user creation and group assignment in Linux.

if [ "$EUID" -ne 0 ]; then
  echo "Please run this script as root or using sudo."
  exit 1
fi

read -p "Enter new username: " USERNAME
read -p "Enter group name: " GROUPNAME

# Create group if it doesn't exist
if ! getent group "$GROUPNAME" > /dev/null; then
  groupadd "$GROUPNAME"
  echo "Group '$GROUPNAME' created."
fi

# Create user and add to group
if id "$USERNAME" &>/dev/null; then
  echo "User '$USERNAME' already exists."
else
  useradd -m -s /bin/bash -G "$GROUPNAME" "$USERNAME"
  echo "User '$USERNAME' created and added to group '$GROUPNAME'."
  passwd "$USERNAME"
fi
