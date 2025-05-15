# Archmageddon Diffusion
### *Running Stable Diffusion WebUI on ROCm, Arch, Docker, and bad decisions*

I began this noble quest thinking I could run [Stable Diffusion WebUI](https://github.com/AUTOMATIC1111/stable-diffusion-webui) **natively** on my hardened Arch system with an AMD GPU. I tweaked environment variables. I patched ELF binaries. I fought `libamdhip64.so` for control of my terminal. I stared into the `venv`, and the `venv` stared back.

Then I gave up and used Docker. Everything can be so easy...

This is the result of that breakdown: a fully containerized, reproducible, and horrifyingly fast setup of Stable Diffusion WebUI running on ROCm and AMD — inside Docker — on Arch. Not hard to create, but fast to copy. Yes, it works. Yes, it's efficient. No, I’m never doing it natively again.

Got from creating an image in 15min to creating the same image in less then 30s. 

High change your gpu will cry, because it has to run so fast. This propably is some art of coil whine, as the gpu is under heavy load.

---

## What This Project Does

- Runs **Stable Diffusion WebUI** inside a **Docker container**
- Uses **AMD ROCm 5.7** and **PyTorch 2.0.1** with Python 3.10
- Mounts your local models, outputs, and extensions
- Runs as a **non-root user** (because WebUI refuses otherwise)
- Enables **TCMalloc** for slightly better CPU memory usage
- Built for **performance, isolation, and long-term reliability**

---

## Quick Start (Very complicated stuff!)

### 1. Build the Docker image

```bash
docker build -t stable-diffusion-amd .
```

### 2. Run it via script
```bash
./run.sh
```
The container will start, the UI will be available at http://localhost:7860, and your AMD GPU will silently scream in binary.

## Some Docker Info
**Mounts:**
    - ./webui/models → /webui/models
    - ./webui/outputs → /webui/outputs
    - ./webui/extensions → /webui/extensions
(Your mounts will propably need some permission update. Currently I am to lazy to change the files to fix this)

**Passes through:**
    - /dev/kfd, /dev/dri
    - Host network (port 7860)

