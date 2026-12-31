FROM rockylinux:9-minimal

RUN microdnf install -y openssh-server openssh-clients python3 sudo && \
    microdnf clean all && \
    ssh-keygen -A && \
    useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]