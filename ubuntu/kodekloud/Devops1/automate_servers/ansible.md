# Ansible
- [Manage web server](../../../../ubuntu/ansible/doc1.md)
```bash
apt search --names-only '^ansible$'
apt install ansible -y
ansible -h
-i specify inventory host path
-m Module Name of the action to execute (default=command)
-a 'opt1=val1 opt2=val2' Command args (params)
--become Run operations with become (does not imply password prompting)
--become-user BECOME_USER Run operations as this user (default=root)
```
