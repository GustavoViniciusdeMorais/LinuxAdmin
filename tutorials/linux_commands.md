# Linux Commands
- [Linux Kungfu](./kungfu.md)
### Find
```bash
# 2>/dev/null for no error output
find / -name "php.ini" 2>/dev/null
find / -type f -name php.ini -exec cat {} \; | head -n 5 2>/dev/null
grep -in 'word.*' $filepath # . is any char and * is as many
grep -in '.*product.*' $(grep -rl product src/)
ls -lh api/src/controllers/* | grep -i 'user.*'
```
---
### Dump file write real time
```bash
tail -f echo_file.txt
echo "test 1" >> echo_file.txt
# netcat example
nc -vl 4005 >> nc.txt &
tail -f nc.txt
nc -v localhost 4005
php
```
---
### Sed
```bash
# -i.bkp is for backup, 2 is for sec line, g is for global
sed -i.bkp '2s/kali/parrot/g' rock.txt
```
---
### CLI Coding
```bash
php -r "print_r(strlen('linux'));" && echo ""
```
---
### AWK Coding and piping
```bash
echo "LINUX" | figlet $1
alias | grep my
echo "abcdef" | awk '{print length($1)}'
echo "test" | awk '{if (length($1) > 2) print $1}'
```
---
### Tips
```bash
cat rock.txt | grep [at] | sort -r
[ ! -d backup1 ] && echo "dir not exists"
ose="kali linux"
echo ${ose:0:3}
wc -l public/index.php # word count
```
---
### Systemctl
```bash
systemctl status nginx
systemctl disable nginx
systemctl stop nginx
```
---
### Optmize
```bash
apt update && apt upgrade -y
apt list --installed
apt remove package
apt purge package
apt autoremove
apt clean
journalctl --vacuum-time=2weeks
df -h
du -sh /home/gustavo/* | sort -h
systemctl list-unit-files --state=enabled
systemctl --type=service --state=running
ps aux --sort=-%mem | head -n 5
```
---
### Env Variables
```bash
nano /etc/environment
OSE='kali'
MYVAR="/var/www/html"
# open new terminal
echo $OSE;
printenv OSE
export OSE='parrot'
unset OSE
```
**second way**
```bash
nano /root/.zshrc # or /root/.bashrc
# Add at the end (must include export)
export MYSQL_HOST="localhost"
export MYSQL_PORT="3306"
export MYSQL_USER="root"
export MYSQL_PASSWORD="your-password"
export MYSQL_DATABASE="your-database"
# Save and exit, then
source /root/.zshrc # or /root/.bashrc
```
---
### Uptime
```bash
uptime
```
---
### JSON
```bash
apt install jq -y
nano ninja.json
cat ninja.json | jq .
cat ninja.json | jq -c .
```
---
### Top
```bash
top
h
Ctrl L # to search string
```
### Socket Statistics
```bash
ss -ntlp | grep ssh
```
---
### Daily Git
```bash
git status
git stash save debug
git restore .
git checkout master
git pull
git branch -r | grep [branch-name]
git checkout -b [branch-name] origin/[branch-name]
git stash apply --index 0
chown -R gustavo:gustavo ./
```
---
### Linux stdin out error
stdin 0, stdout 1, stderr 2
```bash  
read usertext; echo $usertext;

# gets error and moves to stdin
ls /unexistingdirectory 2>&1

ls /unexistingdirectory 2> errors.txt

cat file.txt | grep 'text' | sort > sorted_results.txt

diff <(cat rock.txt) <(ls -lh)
```
---
### Pipe example and file diff
**Options for diff**
- -u; Unified format, with context
    - Output uses `+` for added lines, `-` for deleted lines, and spaces for unchanged context.
- -y; Side-by-side comparison
    - Left column is `test1.txt`, right column is `test2.txt`. Markers in the middle: `<` means only left side has it, `>` means only right side has it, `|` means both sides differ.
- --suppress-common-lines; Used with `-y`, hides identical lines
```bash
cat test1.txt | tr " " "\n" > test1.tmp && mv test1.tmp test1.txt
diff -y --suppress-common-lines test1.txt test2.txt
```
