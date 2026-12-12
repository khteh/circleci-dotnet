FROM mcr.microsoft.com/dotnet/sdk:11.0
LABEL org.opencontainers.image.authors="Kok How, Teh <funcoolgeeek@gmail.com>"
RUN DEBIAN_FRONTEND=noninteractive
RUN apt update -y --fix-missing
RUN apt install -y --no-install-recommends tzdata gnupg2 gnupg libimage-exiftool-perl software-properties-common redis-server sudo apt-transport-https git-lfs openssh-client git unzip postgresql docker-buildx
RUN SUDO_FORCE_REMOVE=yes apt purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false '*-dev'
RUN rm -rf /var/lib/apt/lists/*
RUN rm -f /etc/localtime
RUN ln -s /usr/share/zoneinfo/Asia/Singapore /etc/localtime
RUN echo "Asia/Singapore" | tee /etc/timezone
RUN dpkg-reconfigure --frontend noninteractive tzdata
RUN curl -sL -o /tmp/awscliv2.zip https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip
RUN unzip /tmp/awscliv2.zip -d /tmp
RUN /tmp/aws/install
ENV DOCKER_CLIENT_VER=29.10.2
RUN curl -sL -o /tmp/docker-$DOCKER_CLIENT_VER.tgz https://download.docker.com/linux/static/stable/x86_64/docker-$DOCKER_CLIENT_VER.tgz
RUN tar zxf /tmp/docker-$DOCKER_CLIENT_VER.tgz -C /tmp
RUN mv /tmp/docker/* /usr/bin
RUN curl -sLO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
RUN install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
RUN dotnet tool install --global dotnet-ef
ENV PATH=$PATH:/root/.dotnet/tools
CMD ["bash"]
