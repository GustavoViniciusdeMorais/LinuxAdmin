# Daily Bash Linux CLI
- [Linux Admin](./linux_commands.md)
```bash
mkdir api
cd api
touch index.php
chown -R gustavo:gustavo ./
chmod u+x index.php

tree .
ls -lh ./ | head -3

echo "a3a" | sed -e "s/a/L/g"

find / -type f -name bash_profile >> debug.txt &
find / -type f -regex ".*users.*" 2>/dev/null
grep -in 'word.*' $filepath # . is any char and * is as many
grep -in '.*product.*' $(grep -rl product src/)
ls -lh api/src/controllers/* | grep -i 'user.*'

# find files except
find . -type f ! \( -name '*.yml' -o -name '*.yaml' \)

ssh-keygen -t ed25519 -C "gustavo@email.com"
# send created key to server, must have a previous user in the server
ssh-copy-id -i /root/.ssh/id_ed25519.pub -p 1313 gustavo@[hostname or ip]
eval "$(ssh-agent -s)"
ssh-add /root/.ssh/id_hack
ssh-add -l # list the loaded key by the agent
ssh-add -D
ssh gustavo@[ip] -p [port]

wc -l src/api.php

cat api.php | awk 'NR==3' | awk '{print $2}'

ss -ntlp | grep ssh

php process.php >> debug.txt &
jobs
kill -9 %1

tail -f debug.txt

alias | grep my

free -lh

ps aux | sort -nrk 4 | head -4

df -h | head -5
du -sh /home/gustavo/* | sort -rnk 1 | head -2

stat debug.txt
git show -q [branch name]

[ ! -d backup1 ] && echo "dir not exists" || echo "is dir"

for item in $(ls); do if [ -d $item ];then cd $item && pwd && ls -lh && cd ..; fi done

apt search --names-only '^tor$'
apt search --names-only nslookup

nslookup scanme.nmap.org
```
