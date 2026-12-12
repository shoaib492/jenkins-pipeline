# Vertex Studio — Jenkins + Docker practice

Responsive digital-studio landing page served by Nginx.

## Manual Docker test
```bash
docker build -t vertex-studio .
docker run -d --name vertex-website --restart unless-stopped -p 8000:80 vertex-studio
curl -I http://localhost:8000
```
Open `http://EC2_PUBLIC_IP:8000`. Allow inbound TCP 8000 in the EC2 Security Group (preferably only your IP).

## Jenkins
1. Push these files to GitHub.
2. Create a Jenkins Pipeline job.
3. Select Pipeline script from SCM → Git.
4. Enter repository URL and branch; Script Path: `Jenkinsfile`.
5. Save and Build Now.

The Jenkins agent running this pipeline needs Docker installed and permission to use the Docker daemon. This Jenkinsfile deploys to the same machine/agent where it runs. If your Jenkins agent is separate from the target EC2, configure remote deployment over SSH instead.
Jenkins Webhook Testing - First Commit
