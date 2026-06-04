#!/bin/sh
set -e
DE_NAME="machtde"

# Setup session manager
\cp ./${DE_NAME} /usr/local/bin/
chown root:root /usr/local/bin/${DE_NAME}
chmod 755 /usr/local/bin/${DE_NAME}
\cp ./${DE_NAME}-session /usr/local/bin/
chown root:root /usr/local/bin/${DE_NAME}-session
chmod 755 /usr/local/bin/${DE_NAME}-session


# Setup desktop entry
\cp ./machtde.desktop /usr/share/wayland-sessions/
chown root:root /usr/share/wayland-sessions/machtde.desktop
chmod 644 /usr/share/wayland-sessions/machtde.desktop

# Setup systemd units
\cp systemd/machtde.service /usr/lib/systemd/user/
chown root:root /usr/lib/systemd/user/machtde.service
chmod 644 /usr/lib/systemd/user/machtde.service

# Setup dotfiles
mkdir -p /etc/${DE_NAME}
\cp -r ./dotfiles/* /etc/${DE_NAME}/
chown -R root:root /etc/${DE_NAME}
