Linux Web System Deployment

Overview 
- Ubuntu Server + nginx
- Atomic release using symlink
- HTTP verification
- Automatic rollback on failure

Release FLow
v1 -> v2 -> verify -> rollback if fail

How to reproduce 
1. /safe-deploy.sh v1
2. /safe-deploy.sh v2 v1
3. Remove index.html in v2 to simulate failure

