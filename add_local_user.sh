#!/bin/bash

# --- 1. Check Root User (Security) ---
if [[ "${UID}" -ne 0 ]]; then
   echo "Please run with sudo or as root."
   exit 1
fi

# --- 2. Check Arguments (Validation) ---
if [[ "${#}" -lt 1 ]]; then
   echo "Usage: ${0} USER_NAME [COMMENT]..."
   echo "Create a user with the given name and comment."
   exit 1
fi

# --- 3. Store Variables ---
USER_NAME="${1}"
shift
COMMENT="${@}"

# --- 4. Generate Password (Automation) ---
PASSWORD=$(date +%s%N | sha256sum | head -c12)

# --- 5. Create User ---
useradd -c "${COMMENT}" -m ${USER_NAME}

if [[ "${?}" -ne 0 ]]; then
   echo "The account could not be created."
   exit 1
fi

# --- 6. Set Password ---
echo "${USER_NAME}:${PASSWORD}" | chpasswd

if [[ "${?}" -ne 0 ]]; then
   echo "Password could not be set."
   exit 1
fi

# --- 7. Force Password Change ---
passwd -e ${USER_NAME}

# --- 8. Display Output ---
echo
echo "username: ${USER_NAME}"
echo "password: ${PASSWORD}"
echo "host: $(hostname)"
