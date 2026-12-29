#!/bin/bash

if ! grep -q '^user:' /etc/passwd; then
    useradd -m -s /bin/bash user
    usermod -aG sudo user
    passwd -du user
    echo 'User "user" is now created with no password and sudo rights'
fi