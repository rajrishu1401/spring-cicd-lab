# Experiment 10: CI/CD Pipeline with Spring Boot + Kubernetes

**Student**: Rishu Raj  
**SAP ID**: 500119484  
**Batch**: CCVT_B1

---

## 📋 Project Overview

This project implements a complete CI/CD pipeline using:
- **Spring Boot 3.2.5** (Java 17) REST microservice
- **JUnit 5** automated testing with MockMvc
- **Multi-stage Dockerfile** (Maven builder + JRE runtime)
- **GitHub Actions** CI/CD automation
- **Kubernetes (k3d)** orchestration with rolling updates
- **GitHub Container Registry** (ghcr.io) for image storage

---

## 🏗️ Architecture

```
GitHub Push → GitHub Actions → Quality Gate (Tests) → Docker Build → 
Push to GHCR → Deploy to k3d Kubernetes → Smoke Test
```

**Pipeline Stages:**
1. **unit-test**: Compile & run JUnit 5 tests
2. **build-and-push**: Build multi-stage Docker image, tag with Git SHA, push to ghcr.io
3. **deploy-k3d**: Deploy to Kubernetes with readiness probes, run smoke test

---

## 📂 Project Structure

```
Exp10_SpringBoot/
├── .github/
│   └── workflows/
│       └── ci-cd.yml          # GitHub Actions pipeline
├── k8s/
│   └── deployment.yaml        # Kubernetes manifests
├── src/
│   ├── main/java/com/cloudlab/app/
│   │   └── OrderApplication.java    # Spring Boot app
│   └── test/java/com/cloudlab/app/
│       └── OrderApplicationTest.java # JUnit 5 tests
├── screenshots/               # 12 screenshots (numbered 1-12)
├── Dockerfile                 # Multi-stage container build
├── pom.xml                    # Maven dependencies
├── QUICK_START.md             # Step-by-step instructions
├── verification-log.txt       # Command outputs for grading
└── README.md                  # This file
```

---

## 🚀 Quick Start

### Prerequisites
- Docker installed
- Git installed
- GitHub account
- k3d (for local Kubernetes testing)

### Steps
1. **Follow QUICK_START.md** for detailed instructions
2. Take **12 screenshots** as specified
3. Fill **verification-log.txt** with command outputs
4. Submit GitHub repo URL

---

## 📸 Required Screenshots (12 Total)

### Local Testing (3)
1. `mvn clean test` output showing tests passed
2. `docker build` successful completion
3. `docker exec <container> whoami` showing `appuser`

### GitHub Actions (4)
4. GitHub Actions workflow YAML file
5. All 3 jobs succeeded (green checkmarks)
6. GitHub Container Registry package with git SHA tag
7. Failed PR (quality gate blocked)

### Kubernetes (5)
8. `k3d cluster create` output
9. `kubectl get pods` showing 2 running pods
10. `curl` JSON response from endpoint
11. `kubectl describe deployment` showing probes
12. `kubectl rollout history` after undo

---

## 🎯 Key Features

### Application Endpoints
- `GET /api/v1/status` - Returns service status and version
- `GET /healthz` - Kubernetes readiness/liveness probe

### Security
- Non-root user (`appuser`) in container
- Minimal JRE Alpine image (no JDK bloat)
- Resource limits defined in Kubernetes

### Zero-Downtime Deployment
- RollingUpdate strategy with `maxUnavailable: 0`
- HTTP readiness probes ensure traffic only goes to healthy pods
- Liveness probes restart crashed containers

### Quality Gates
- JUnit 5 tests must pass before build
- Broken PRs are automatically blocked
- Immutable image tagging with Git SHA

---

## 🧪 Testing

### Run Tests Locally
```bash
mvn clean test
```

### Run Container Locally
```bash
docker build -t order-service:local .
docker run -p 8080:8080 -e APP_VERSION=1.0.0-local order-service:local
curl http://localhost:8080/api/v1/status
```

### Deploy to Local Kubernetes
```bash
k3d cluster create local-cicd -p "8081:30080@server:0"
k3d image import order-service:local
kubectl apply -f k8s/deployment.yaml
curl http://localhost:8081/api/v1/status
```

---

## 📊 Grading Rubric (100 Points)

| Dimension | Points | Verification |
|-----------|--------|--------------|
| Stateless Microservice & JUnit Gate | 20 | `mvn -B clean test` |
| Multi-Stage Dockerfile & Security | 25 | `docker exec whoami` |
| GitHub Actions Pipeline Chaining | 25 | `gh run list` |
| Zero-Downtime K8s Rollout | 20 | `kubectl describe` |
| Rollback & Smoke Verification | 10 | `kubectl rollout history` |

---

## 🎓 Learning Outcomes

✅ Automated CI/CD pipeline from scratch  
✅ Container security best practices  
✅ Kubernetes rolling updates and probes  
✅ Infrastructure as Code (IaC)  
✅ Quality gates and automated testing  
✅ Zero-downtime deployments  

---

## 📝 Submission

Submit:
1. **GitHub Repository URL** (this repo, public)
2. **verification-log.txt** (with actual command outputs)
3. **12 screenshots** (in screenshots/ folder)

---

## 🔗 Resources

- Lab Manual: [Original PDF]
- GitHub Actions Docs: https://docs.github.com/en/actions
- k3d Documentation: https://k3d.io/
- Spring Boot Guide: https://spring.io/guides

---

**Repository**: https://github.com/YOUR_USERNAME/spring-cicd-lab  
**Date**: December 1, 2026
