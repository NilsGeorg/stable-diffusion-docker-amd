FROM rocm/pytorch:rocm5.7_ubuntu22.04_py3.10_pytorch_2.0.1

RUN apt update && apt install -y \
    git wget curl vim python3.10-venv ffmpeg libgl1 bc libgoogle-perftools-dev \
    && apt clean

# Clone Stable Diffusion WebUI
RUN git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui /webui
WORKDIR /webui

# Preinstall venv
RUN python3 -m venv /webui/venv && \
    /webui/venv/bin/pip install --upgrade pip && \
    /webui/venv/bin/pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/rocm5.7 && \
    /webui/venv/bin/pip install -r /webui/requirements_versions.txt

ENV TORCH_COMMAND="pip install torch torchvision --index-url https://download.pytorch.org/whl/rocm5.7"
ENV COMMANDLINE_ARGS="--skip-torch-cuda-test --medvram --opt-sdp-attention --disable-nan-check --no-half-vae"

# Create non-root user
RUN useradd -m webuiuser
RUN chown -R webuiuser:webuiuser /webui
USER webuiuser

# Entry point
CMD ["./webui.sh"]
