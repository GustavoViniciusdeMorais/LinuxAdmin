### Main Linux Service manage example
- systemd systemctl
- usually uses etc dir
```bash
ls /etc/*http*
systemctl start httpd
pmap [pid id] | less
pmap [pid id] | grep ".*lib.*"

ls /etc/httpd/*conf*

netstat -taupe # or -taupen

curl -Ik localhost:80

# see the demon files
lof | grep [pid id] | grep log
# files descriptors
ls -l /proc/[pid id]/fd
```
