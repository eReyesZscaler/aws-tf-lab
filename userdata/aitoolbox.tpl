# Update local packages
sudo yum update -y

# Install Docker via Amazon Linux Extras
sudo amazon-linux-extras install docker -y

# Start the Docker service
sudo service docker start

# Enable Docker to start automatically at boot
sudo systemctl enable docker

# Add your user (ec2-user) to the docker group to run commands without sudo
sudo usermod -a -G docker ec2-user


#setup docker compose
sudo mkdir -p /usr/libexec/docker/cli-plugins

sudo curl -SL https://github.com/docker/compose/releases/latest/download/docker-compose-linux-$(uname -m) -o /usr/libexec/docker/cli-plugins/docker-compose

sudo chmod +x /usr/libexec/docker/cli-plugins/docker-compose