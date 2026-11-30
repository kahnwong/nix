# Networking

```bash
# list connections
nmcli connection show

# enable automatic connection on boot
sudo nmcli connection modify "$CONNECTION_NAME" connection.autoconnect yes

# add wigeguard config
sudo nmcli connection import type wireguard file "$WIREGUARD_CONF"
```
