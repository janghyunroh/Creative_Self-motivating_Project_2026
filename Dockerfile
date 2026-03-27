FROM pytorch/pytorch:2.5.1-cuda12.1-cudnn9-devel

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

# 기본 시스템 패키지
RUN apt-get update && apt-get install -y \
    git \
    wget \
    curl \
    vim \
    build-essential \
    libgl1-mesa-glx \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# pip 업그레이드
RUN pip install --upgrade pip

# PyTorch 계열 (base 이미지에 포함되어 있으나 버전 고정)
RUN pip install --no-cache-dir \
    torch==2.5.1+cu121 \
    torchvision==0.20.1+cu121 \
    torchaudio==2.5.1+cu121 \
    --index-url https://download.pytorch.org/whl/cu121

# 핵심 딥러닝 / 연구 패키지
RUN pip install --no-cache-dir \
    pytorch-lightning==2.6.1 \
    torchmetrics==1.8.2 \
    transformers==5.2.0 \
    tokenizers==0.22.2 \
    safetensors==0.7.0 \
    sentencepiece==0.2.1 \
    tiktoken==0.12.0 \
    huggingface_hub==1.4.1

# 데이터 처리 / 분석
RUN pip install --no-cache-dir \
    numpy==2.2.6 \
    pandas==2.3.3 \
    scipy==1.15.3 \
    scikit-learn==1.7.2 \
    matplotlib==3.10.8 \
    seaborn==0.13.2 \
    opencv-python-headless==4.13.0.92 \
    pillow==12.1.1 \
    imageio==2.37.2 \
    imageio-ffmpeg==0.6.0

# 유틸리티
RUN pip install --no-cache-dir \
    hydra-core==1.3.2 \
    omegaconf==2.3.0 \
    wandb==0.24.2 \
    tensorboard==2.20.0 \
    tqdm==4.67.3 \
    rich==14.3.3 \
    gitpython==3.1.46 \
    psutil==7.2.2 \
    pyyaml==6.0.3 \
    requests==2.32.5 \
    httpx==0.28.1 \
    nvitop

# PDF / 문서 처리
RUN pip install --no-cache-dir \
    pdfminer.six==20251230 \
    pdfplumber==0.11.9 \
    PyMuPDF==1.27.1

# 의존성 버전 고정
RUN pip install --no-cache-dir \
    fsspec==2026.2.0 \
    sympy==1.14.0 \
    urllib3==2.6.3 \
    packaging==26.0 \
    filelock==3.24.3 \
    attrs==25.4.0 \
    certifi==2026.1.4 \
    charset-normalizer==3.4.4 \
    Jinja2==3.1.6 \
    lightning-utilities==0.15.2 \
    sentry-sdk==2.52.0 \
    setuptools==81.0.0 \
    pytz==2025.2 \
    yarl==1.22.0 \
    Werkzeug==3.1.5 \
    async-timeout==5.0.1

WORKDIR /workspace

# 사용자 생성 (호스트 UID/GID 10000과 동일하게 맞춤)
RUN groupadd -g 10000 jhroh && \
    useradd -m -u 10000 -g 10000 -s /bin/bash jhroh && \
    echo 'jhroh ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers && \
    chown jhroh:jhroh /workspace

# jhroh .bashrc 설정 (conda + 색상 프롬프트)
RUN echo '\n# conda 초기화\n. /opt/conda/etc/profile.d/conda.sh\nconda activate base\n\n# 색상 프롬프트\nexport PS1='"'"'\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]$ '"'"'\n\n# ls 색상\nalias ls='"'"'ls --color=auto'"'"'\nalias ll='"'"'ls -alF --color=auto'"'"'\n\n# grep 색상\nalias grep='"'"'grep --color=auto'"'"'' >> /home/jhroh/.bashrc

USER jhroh

CMD ["/bin/bash"]
