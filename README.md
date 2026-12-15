# Practice Website – Docker + CI/CD (port 8082)

Static website (BZU Sub-Campus Lodhran) served by nginx on **port 8082**.

```
practice-project/
├── public/                  # your website files (home.html is the main page)
├── nginx.conf               # listens on 8082
├── Dockerfile
├── docker-compose.yml
└── .github/workflows/
    ├── ci.yml               # build + smoke test on every push / PR
    └── cd.yml               # push image to GHCR, deploy to Kali VM
```

## 1. Test locally (optional)
```bash
docker compose up --build
# open http://localhost:8082
```

## 2. Push to GitHub
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```
CI runs automatically. When CI passes on `main`, CD builds the image and
pushes it to `ghcr.io/<your-username>/<your-repo>:latest`.

In the repo: **Settings → Actions → General → Workflow permissions →
"Read and write permissions"**.

## 3. Prepare the Kali VM (VMware)
```bash
sudo apt update
sudo apt install -y docker.io curl
sudo systemctl enable --now docker
sudo usermod -aG docker $USER      # log out and back in afterwards
```

### Install the self-hosted runner on Kali
GitHub-hosted runners cannot reach a VM on your laptop, so the deploy job runs
*on the Kali VM itself*:

1. GitHub repo → **Settings → Actions → Runners → New self-hosted runner → Linux x64**.
2. Run the download/configure commands GitHub shows, inside the VM.
   When asked for labels, enter: `kali`  (the workflow uses `self-hosted, linux, kali`).
3. Start it:
   ```bash
   ./run.sh                       # or: sudo ./svc.sh install && sudo ./svc.sh start
   ```

## 4. Open in the browser
Find the VM's IP: `ip a` (e.g. 192.168.x.x), then open:

```
http://<kali-vm-ip>:8082
```
- VMware network adapter **Bridged** or **Host-only/NAT**: the host can reach the VM IP directly.
- If it doesn't load, check the firewall: `sudo ufw allow 8082/tcp` (if ufw is enabled).
- Inside the VM itself: `http://localhost:8082`.

## Notes
- `/` serves `home.html`; `/index.html` redirects to `/`.
- Health check URL: `/healthz`.
