### Uninstall services or packages from sh
```bash
sudo su
# 1. Stop and remove the service (if any)
systemctl stop xollama 2>/dev/null
systemctl disable xollama 2>/dev/null
rm -f /etc/systemd/system/xollama.service

# 2. Remove the binary
rm -f $(which xollama)

# 3. Remove libraries and data
rm -rf /usr/local/lib/xollama /usr/share/xollama
rm -rf /usr/bin/xollama

# 4. Remove user/group (if created)
userdel xollama 2>/dev/null
groupdel xollama 2>/dev/null
```
---
