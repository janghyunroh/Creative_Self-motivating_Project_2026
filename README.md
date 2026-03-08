
---

## 🚀 프로젝트 개요: 디지털 트윈 기반 실세계 AI 서비스 개발 및 배포

### 1. 프로젝트 배경 및 목적

본 프로젝트는 **'창의 자율 프로젝트(Creative and Self-motivating Project)'** 수업의 일환으로 진행되며, 가상 환경에서 현실 세계를 완벽하게 모사하는 **디지털 트윈(Digital Twin) 생태계 구축**을 핵심 목표로 합니다.

물리 법칙과 렌더링이 적용된 가상 세계에서 고품질의 합성 데이터를 생성하거나 강화학습 시뮬레이션을 수행하고, 이를 바탕으로 실세계에 즉시 적용 가능한 AI 서비스를 개발하는 것이 주된 목적입니다. 최종적으로는 무거운 시뮬레이터 전체를 구동하는 대신, 개발된 AI 서비스와 필수 기능만을 패키징하여 독립적인 소프트웨어 형태로 사용자에게 배포(Deployment)하는 것까지 포괄합니다.

### 2. 핵심 기술 스택

* **운영체제 (OS):** Ubuntu 24.04 (FUSE 라이브러리 호환성 세팅 적용)

* **핵심 플랫폼:** NVIDIA Omniverse Ecosystem 

* **시뮬레이션 엔진:** NVIDIA Isaac Sim (물리 엔진, 로봇 공학 및 데이터 합성 지원) 

* **개발 및 배포 프레임워크:** Omniverse `kit-app-template` (OpenUSD 기반 맞춤형 데스크톱/클라우드 앱 제작 및 패키징 도구) 



### 3. 프로젝트 디렉토리 구조 및 자원 관리 전략

단순 튜토리얼 수준의 단일 폴더 테스트를 넘어, 한 학기 이상의 장기 프로젝트 유지보수와 Git 버전 관리를 위해 **시뮬레이션 엔진(Isaac Sim)과 개발 워크스페이스(Workspace)를 물리적으로 철저히 분리**하여 관리합니다.

```text
~ (Home Directory)
├── isaacsim/                     # ⚙️ Isaac Sim 엔진 본체 (수십 GB, 버전 업데이트 시 교체 용이)
│   ├── extscache/
│   ├── ... (설치된 엔진 파일들)
│
└── workspace/
    └── csp_digital_twin/         # 🚀 실제 Git 버전 관리가 이루어질 프로젝트 메인 폴더
        │
        [cite_start]├── kit-app-template/     # 맞춤형 옴니버스 앱 뼈대 및 배포용 빌드 폴더 [cite: 80, 81]
        │
        ├── assets/               # 3D 에셋 보관소 (용량이 크므로 별도 백업 또는 Symlink 권장)
        │   ├── environments/     # 배경, 공장, 방 등의 3D 맵 (USD 형식)
        │   ├── robots/           # 로봇 관절, 물리 속성이 부여된 모델
        │   └── materials/        # 질감, 텍스처 파일
        │
        ├── ai_service/           # AI 모델 및 서비스 로직 (프로젝트의 핵심)
        │   ├── models/           # 학습된 딥러닝 모델 가중치 (.pt, .onnx 등)
        │   ├── inference.py      # 실시간 추론 스크립트
        │   └── api_server.py     # 외부 배포용 API 서버 코드 (예: FastAPI 등)
        │
        ├── scripts/              # 시뮬레이션 제어 및 Headless 자동화 스크립트
        │   ├── data_generator.py # 합성 데이터(Synthetic Data) 추출 자동화
        │   └── scene_builder.py  # 파이썬 코드로 환경을 동적으로 구성하는 스크립트
        │
        ├── data/                 # ⚠️ 시뮬레이터 생성 데이터 (.gitignore 등록 필수)
        │   ├── raw_synthetic/    # 렌더링된 이미지, Bounding Box 등
        │   └── processed/        # AI 학습을 위해 전처리된 데이터
        │
        ├── configs/              # 환경 설정 파일 모음
        │   ├── physics_cfg.yaml  # 마찰계수, 중력 등 물리 파라미터
        │   └── camera_cfg.yaml   # 센서, 카메라 위치 및 해상도 설정
        │
        ├── logs/                 # 시뮬레이션 및 시스템 로그
        ├── .gitignore
        └── README.md

```

### 4. 개발 워크플로우 (Architecture & Phases)

프로젝트는 엔진의 무거운 로직과 실제 서비스 코드를 분리하는 투트랙(Two-track) 전략으로 진행됩니다.

* **Phase 1: 인프라 및 엔진 세팅**
  Ubuntu 24.04 환경에 맞춰 Isaac Sim Standalone 버전을 `~/isaacsim` 등 독립된 경로에 설치하여 강력한 백엔드 물리/렌더링 엔진으로 활용합니다.




* **Phase 2: 맞춤형 앱 프레임워크 구축**
  프로젝트 워크스페이스 내에 NVIDIA의 `kit-app-template` 저장소를 클론하여 , 나만의 확장(Extension) 앱을 위한 빈 뼈대를 생성합니다.




* **Phase 3: 디지털 트윈 구현 및 AI 모델링**
  `assets/` 폴더의 가상 환경(USD 에셋)을 구성하고, `scripts/` 와 `ai_service/` 폴더를 활용해 Isaac Sim 엔진 위에서 AI 모델 학습용 데이터를 수집하거나 알고리즘을 테스트합니다.


* **Phase 4: 경량화 및 배포 (Deployment)**
  완성된 AI 로직과 필수 Omniverse 기능만을 묶어, 템플릿 내 `./repo.sh build` 명령어를 통해 독립 실행이 가능한 깔끔한 형태의 애플리케이션으로 패키징하여 배포합니다.





### 5. 프로젝트의 의의

단순히 주어진 환경에서 코드를 돌려보는 것을 넘어, **NVIDIA Omniverse 생태계의 Kit SDK 아키텍처를 근본적으로 이해**하고 앱을 바닥부터 조립하는 과정입니다. 이는 향후 대규모 산업용 시뮬레이션, 로보틱스, 그리고 AI 에이전트 개발 분야에서 요구되는 핵심 소프트웨어 엔지니어링 역량을 증명하는 결과물이 될 것입니다.

