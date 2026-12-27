# Ssh agent

### Send pub key to server admin
```bash
# control ssh socket
systemctl stop ssh.socket
systemctl disable ssh.socket
systemctl start ssh.socket

ssh-keygen -t ed25519 -C "ghost@kali.com"

# send created key to server, must have a previous user in the server
ssh-copy-id -i /root/.ssh/id_hack.pub -p 1313 user@[hostname or ip]

eval "$(ssh-agent -s)"

ssh-add /root/.ssh/id_hack

ssh-add -l # list the loaded key by the agent
# to remove all identities
ssh-add -D

cat /root/.ssh/id_hack.pub

# In server
mkdir /home/gustavo/.ssh/
touch /home/gustavo/.ssh/authorized_keys
echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH..." >> /home/gustavo/.ssh/authorized_keys
service ssh restart

# At client
ssh gustavo@[ip] -p [port]
test connection ssh -T git@github.com
```
```bash
git config --global user.name "Your Name"
git config --global user.email "youremail@yourdomain.com"
```
---
### SSH Tunnel
```bash
# Requirements
apt install openssh-server -y
apt install curl -y
apt install nginx -y
apt install tcpdump -y

# Start services
service nginx start
service ssh start

# Check ports
ss -ntlp | grep -E ":22|:80"

# Open tunnel, must be in foreground
ssh -L 8080:target_host:80 user@ssh_server

# -i is interface, -A is ASC, -l is line buffered,
tcpdump -i lo -A -l 'tcp port 8080' | grep --line-buffered -E 'GET|HTTP'

# curl to see the request encrypts
curl -Ik localhost:8080
```
---
