cd /mnt/c/Users/deepa/Downloads

# ssh 
ssh -i "jenkins.pem" ubuntu@ec2-16-171-230-224.eu-north-1.compute.amazonaws.com

# install java 17
sudo apt update
sudo apt install openjdk-17-jre

java --version

# Add the Jenkins repository key
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key

# Add the Jenkins repository to the system
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian-stable binary/" | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update the package index and install Jenkins
sudo apt-get update
sudo apt-get install jenkins

# status of jenkins
sudo systemctl start jenkins
sudo systemctl enable jenkins

# jenkins passwords
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
# configuration of ip
 cat jenkins.model.JenkinsLocationConfiguration.xml
