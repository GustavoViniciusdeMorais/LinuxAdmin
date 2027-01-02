# For Tests
**Main Refs:**
- [Rocky Linux](https://hub.docker.com/_/rockylinux)
- []
```bash
docker build -t centserver:v1 --file=centserver.dockerfile .

docker run -it -d --name centserver -p 23:22 -p 83:80 --network=host centserver:v1

# 127.0.0.1 centserver
nano /etc/hosts

nc -v centserver 22 -w 1

# remove old host key in ansible cli host
ssh-keygen -f '/root/.ssh/known_hosts' -R 'centserver'

ansible -i inventory -m ping all
```
### Local test
```bash
service ssh start
ssh-keygen -t ed25519 -C "gustavocop14dos@gmail.com"
chown -R gustavo:gustavo /home/gustavo/.ssh/authorized_keys
ssh-copy-id -i /root/.ssh/id_localhost gustavo@localhost
nano /etc/hosts
ansible -m ping -i inventory mylocal
```
**centserver.dockerfile**
```dockerfile
FROM rockylinux:9-minimal

RUN microdnf install -y openssh-server openssh-clients python3 sudo && \
    microdnf clean all && \
    ssh-keygen -A && \
    useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
```
