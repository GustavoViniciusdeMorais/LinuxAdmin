# Linux Admin

- [Daily Bash](./tutorials/daily_bash.md)
- [UserGroups](./tutorials/user_groups.md)
- [CronJob](./tutorials/cronjob.md)
- [Files and Directories](./tutorials/files_directories.md)
- [Ssh agent client](./tutorials/ssh.md)
- [Process Management](./tutorials/process_management.md)
- [Alias commands](./tutorials/alias.md)
- [Admin tips](./tutorials/linux_commands.md)
- [Kungfu commands](./tutorials/kungfu.md)
- [Networking](./tutorials/networking.md)
- [Main Linux Service Manage](./tutorials/main_manage_services.md)
- [Servers](./tutorials/servers)
- [DistributedFileSystem](./tutorials/DistributedFileSystem.md)
- [Third party repo etc sources](./tutorials/third_part_repos.md)
- [Config ZSH](./tutorials/config_zsh.md)

## KodeKloud Devops
- [lfcs essential cli](./tutorials/lfcs_admin/essential_commands.md)
- [kodekloud main](./tutorials/kodekloud/kodekloudmain.md)
- [Ansible tutorials](./tutorials/ansible/doc1.md)

### Add current user permission to files in the folder
```sh
sudo chown -R $USER:$USER .
```
### Search for text inside files
```sh
sudo grep -iR "needle" path/
```
### Manage services start at boot
```sh
systemctl list-unit-files | grep ollama
systemctl disable ollama.service
```
### Hardware infos
```sh
cat /proc/cpuinfo | head
free -lh
df -H
```
### tar zip unzip
```bash
# tar -czvf phpgeobash.tar.gz --exclude='vendor' Studies/PhpProjectSetup/*
tar -cvf hacking_current.tar --exclude='vendor' ../Studies/Hacking/*
tar -xvf hacking_current.tar # extract
tar -t -f site.tar # show tar contents
tar -x -O -f images/parrot_2.tar manifest.json | jq .
```
### Nice letters
```bash
apt install figlet -y
figlet LINUX
```
### Color cli
```bash
echo -e "\e[34m" # colors ansi code
# echo -e "\e[0m" # reset
# idea for zsh cli
# (root㉿ghost-kali)$>
```
