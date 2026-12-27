# First Twelve Tasks
### Crond
```bash
ssh user@server
yum update -y --skip-broken --nobest
yum install cronie -y
systemctl status crond
crontab -e
# */5 * * * * echo hello > /tmp/cron_text
```
---
