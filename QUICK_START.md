# Quick Start - 12 Screenshot Lab

## Prerequisites Check

Before starting, make sure you have:
- [ ] GitHub account
- [ ] Git installed: `git --version`
- [ ] Docker installed: `docker --version`
- [ ] Java 17 (optional - Docker handles it): `java -version`
- [ ] Maven (optional - Docker handles it): `mvn -version`

---

## 🚀 Step-by-Step Commands

### 1. Create GitHub Repository (5 min)

Go to: https://github.com/new
- Name: `spring-cicd-lab`
- Public repository
- NO README, NO .gitignore
- Click Create

**Copy your repository URL** (you'll need it)

---

### 2. Initialize Local Repository

```powershell
cd "d:\Courses\BTech\7th_Sem\CloudApplication\Lab\Exp10_SpringBoot"

# Initialize git
git init
git branch -M main

# Add all files
git add .
git commit -m "feat: initial CI/CD pipeline with Spring Boot"

# Connect to GitHub (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/spring-cicd-lab.git
git push -u origin main
```

---

### 3. Test Locally (if Maven installed)

```powershell
# Test
mvn clean test

# Screenshot 1: Take screenshot of test output showing "Tests run: 2, Failures: 0"
```

If you don't have Maven, skip this - GitHub Actions will run tests.

---

### 4. Build Docker Image

```powershell
docker build -t order-service:local .

# Screenshot 2: Take screenshot of successful build output
```

---

### 5. Test Docker Container

```powershell
# Run container
docker run -d --name test-order -p 8080:8080 -e APP_VERSION=1.0.0-local order-service:local

# Wait 10 seconds for startup
Start-Sleep -Seconds 10

# Test endpoint
curl http://localhost:8080/api/v1/status

# Check non-root user
docker exec test-order whoami

# Screenshot 3: Take screenshot showing 'appuser'

# Cleanup
docker rm -f test-order
```

---

### 6. Monitor GitHub Actions

1. Go to your GitHub repo
2. Click **Actions** tab
3. You should see a workflow running

**Screenshot 4**: GitHub Actions workflow YAML file (in .github/workflows/ci-cd.yml)
**Screenshot 5**: All 3 jobs succeeded (green checkmarks)

Wait for pipeline to complete (~5-10 minutes)

---

### 7. Verify Container Registry

1. Go to your GitHub profile
2. Click **Packages** tab
3. You should see `spring-cicd-lab` package

**Screenshot 6**: Package in GitHub Container Registry with git SHA tag

---

### 8. Test Quality Gate (Broken PR)

```powershell
# Create feature branch
git checkout -b test/broken-status

# Edit src/main/java/com/cloudlab/app/OrderApplication.java
# Line 20: Change "OPERATIONAL" to "DEGRADED"

git add .
git commit -m "test: break status endpoint"
git push origin test/broken-status
```

Go to GitHub → Create Pull Request

**Screenshot 7**: PR showing failed unit-test job (red X)

---

### 9. Local Kubernetes Setup

Install k3d (if not already):
```powershell
# Option 1: Chocolatey (run as Admin)
choco install k3d

# Option 2: Download from https://k3d.io/
```

Create cluster:
```powershell
k3d cluster create local-cicd -p "8081:30080@server:0" --wait

# Screenshot 8: Take screenshot of cluster creation output
```

---

### 10. Deploy to Kubernetes

```powershell
# Import local image
k3d image import order-service:local -c local-cicd

# Replace placeholders in deployment.yaml
$content = Get-Content k8s/deployment.yaml -Raw
$content = $content -replace 'IMAGE_PLACEHOLDER', 'order-service:local'
$content = $content -replace 'VERSION_PLACEHOLDER', '1.0.0-local'
$content | kubectl apply -f -

# Wait for rollout
kubectl rollout status deployment/order-service

# Check pods
kubectl get pods -l app=order-service -o wide

# Screenshot 9: Take screenshot showing 2 pods Running
```

---

### 11. Test Kubernetes Deployment

```powershell
# Test endpoint
curl http://localhost:8081/api/v1/status

# Screenshot 10: Take screenshot of JSON response

# Check deployment details
kubectl describe deployment order-service

# Screenshot 11: Take screenshot showing readinessProbe and livenessProbe
```

---

### 12. Test Rollback

```powershell
# Simulate bad deployment
kubectl set image deployment/order-service order-service=order-service:broken --record

# Wait 30 seconds (it will fail)
Start-Sleep -Seconds 30

# Rollback
kubectl rollout undo deployment/order-service

# Check history
kubectl rollout history deployment/order-service

# Screenshot 12: Take screenshot of rollout history showing revisions
```

---

## 📝 Create Verification Log

Fill in `verification-log-template.txt` with outputs from:
1. `mvn -B clean test`
2. `docker exec test-order whoami`
3. `gh run list --limit 3` (or screenshot from GitHub web)
4. `kubectl describe deploy order-service`
5. `kubectl rollout history deploy/order-service`

---

## ✅ Submission Checklist

- [ ] GitHub repository is public
- [ ] All 12 screenshots in `screenshots/` folder
- [ ] verification-log.txt filled with actual outputs
- [ ] At least 1 successful GitHub Actions run
- [ ] README.md has repository overview

---

## 📦 Submit

1. GitHub Repository URL
2. verification-log.txt (or embed in repo)
3. 12 screenshots (in repo under screenshots/)

---

**Estimated Total Time: 60-90 minutes**

Good luck! 🚀
