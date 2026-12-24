#!/bin/bash
repos='LinuxAdmin Git_Basic_Commands PhpProjectSetup  Database_Studies WebServices_Studies Hacking_Studies Docker_Study Shell_Scripts'
for repo in $repos; do 
    echo "Folder: ${repo}";
    cd /home/gustavo/Studies/$repo;
    echo "Branch: $(git branch --show-current)";
    git pull; echo "";
done
