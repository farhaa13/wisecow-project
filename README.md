# Wisecow Application – DevOps Automation Project

## Project Overview

This project demonstrates practical DevOps implementation through Docker containerization, Kubernetes deployment, CI/CD automation, TLS configuration, and Bash scripting.

The project includes two automation scripts:
- System Health Monitoring Script
- Web Server Log File Analyzer

## Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- Docker
- Docker Hub
- Kubernetes
- Minikube
- Git and GitHub
- GitHub Actions
- NGINX Ingress Controller
- OpenSSL and TLS

---

# Problem Statement 1: Wisecow Application Deployment

## Objective

Containerize and deploy the Wisecow application on Kubernetes with secure HTTPS communication.

## Implementation

1. Cloned the Wisecow application source code.
2. Created a Dockerfile to containerize the application.
3. Built and pushed the Docker image to Docker Hub.
4. Created Kubernetes Deployment and Service resources.
5. Deployed the application using Minikube.
6. Configured NGINX Ingress Controller.
7. Generated a self-signed TLS certificate using OpenSSL.
8. Created a Kubernetes TLS Secret.
9. Configured HTTPS routing through Kubernetes Ingress.
10. Implemented CI/CD automation using GitHub Actions.

## CI/CD Pipeline

The GitHub Actions workflow performs:

- Source code checkout.
- Docker image build.
- Docker Hub authentication.
- Docker image push.
- Kubernetes deployment image update.
- Deployment rollout verification.
- <img width="1905" height="983" alt="Screenshot 2026-12-21 165153" src="https://github.com/user-attachments/assets/12dbb669-2165-42a8-8f42-2747170dc02d" />


## TLS Configuration

- Generated a self-signed TLS certificate.
- Stored the certificate and private key in a Kubernetes TLS Secret.
- Configured NGINX Ingress to route HTTPS traffic to the Wisecow service.
- Hostname used: `wisecow.local`
<img width="1897" height="570" alt="Screenshot 2026-12-21 174752" src="https://github.com/user-attachments/assets/0947fe5c-4b3f-4c25-a2fc-aad0bcb105f7" />


Note: The private TLS key and certificate are not committed to this repository.


---

# Problem Statement 2: Bash Automation Scripts

## Script 1: System Health Monitoring

**File:** `scripts/system-health-monitor/system_health.sh`

### Objective

Monitor Linux system health and identify resource usage that exceeds predefined thresholds.

### Features

- Checks CPU utilization.
- Checks memory utilization.
- Checks disk utilization.
- Counts running processes.
- Displays the top five CPU-consuming processes.
- Generates alerts when CPU, memory, or disk usage exceeds 80%.
- Stores alerts and monitoring results in a log file.

### Execution

```bash
cd scripts/system-health-monitor
chmod +x system_health.sh
./system_health.sh
```

### Log File

```bash
cat ~/system_health.log
```

---

## Script 2: Web Server Log File Analyzer

**File:** `scripts/log-file-analyzer/log_analyzer.sh`

### Objective

Analyze Apache or NGINX access logs and generate a summarized report.

### Features

- Counts total HTTP requests.
- Identifies HTTP 404 errors.
- Counts successful HTTP 200 responses.
- Displays HTTP status-code statistics.
- Identifies the top five most requested pages.
- Identifies the top five IP addresses generating requests.

### Execution

```bash
cd scripts/log-file-analyzer
chmod +x log_analyzer.sh
./log_analyzer.sh sample_access.log
```

You can also analyze an existing NGINX access log:

```bash
./log_analyzer.sh /var/log/nginx/access.log
```

For Apache:

```bash
./log_analyzer.sh /var/log/apache2/access.log
```

The log file must be readable by the user running the script.

---

## Project Directory Structure

```text
wisecow-project/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── wisecow-ingress.yaml
│
├── scripts/
│   ├── system-health-monitor/
│   │   └── system_health.sh
│   │
│   └── log-file-analyzer/
│       ├── log_analyzer.sh
│       └── sample_access.log
│
├── Dockerfile
├── wisecow.sh
├── .gitignore
└── README.md
```

## Learning Outcomes

- Hands-on Docker containerization.
- Kubernetes deployment and service management.
- CI/CD pipeline automation.
- NGINX Ingress and TLS configuration.
- Linux system monitoring using Bash.
- Web server log analysis using Linux commands.
- Git version control and GitHub collaboration.

## Repository

GitHub: https://github.com/farhaa13/wisecow-project

Docker Hub: https://hub.docker.com/r/farhaa13/wisecow
