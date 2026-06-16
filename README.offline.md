# 폐쇄망용 Jira, Jenkins, Confluence 실습 가이드

이 문서는 인터넷 연결이 없는 폐쇄망 환경에서 Jira, Jenkins, Confluence를 실습하기 위한 기본 가이드입니다.

## 0단계: 폐쇄망 특성

- 인터넷 액세스가 제한된 환경에서 외부 레지스트리 사용이 불가합니다.
- 필요한 Docker 이미지, 설치 파일, 라이선스 자료를 사전에 외부망에서 확보하여 내부망으로 이동해야 합니다.
- 내부망에서만 사용할 수 있도록 로컬 레지스트리 또는 파일 기반 배포를 준비합니다.

## 1단계: 필요한 리소스 준비

### WSL 및 Docker Desktop 설치
- Windows 10/11에서는 WSL2 설치를 권장합니다. 관리자 PowerShell에서:

```powershell
wsl --install
wsl --set-default-version 2
```

- Ubuntu/Debian 배포판을 Microsoft Store에서 설치합니다.
- Docker Desktop을 설치한 뒤 WSL 통합을 활성화합니다.
- 폐쇄망 환경에서는 Docker Desktop의 프록시 설정과 사내 CA 인증서를 미리 구성합니다.

### Docker 이미지
폐쇄망에서는 `docker pull`을 직접 사용할 수 없으므로 아래 리소스를 외부망에서 준비하여 내부망으로 옮깁니다.

- Jenkins 이미지: `jenkins/jenkins:lts`
- Jira 이미지: `atlassian/jira-software:8.20.10`
- Confluence 이미지: `atlassian/confluence-server:7.19.5`

#### 준비 방법
1. 외부망에서 다음 명령으로 이미지 다운로드:

```powershell
docker pull jenkins/jenkins:lts
docker pull atlassian/jira-software:8.20.10
docker pull atlassian/confluence-server:7.19.5
```

2. 이미지 저장:

```powershell
docker save -o jenkins-lts.tar jenkins/jenkins:lts
docker save -o jira-software-8.20.10.tar atlassian/jira-software:8.20.10
docker save -o confluence-server-7.19.5.tar atlassian/confluence-server:7.19.5
```

3. 저장한 tar 파일을 USB 또는 내부망 파일 공유로 이동합니다.

4. 내부망에서 이미지 로드:

```powershell
docker load -i jenkins-lts.tar
docker load -i jira-software-8.20.10.tar
docker load -i confluence-server-7.19.5.tar
```

5. 내부 레지스트리에 태그 변경(옵션):

```powershell
docker tag jenkins/jenkins:lts local/jenkins:lts
docker tag atlassian/jira-software:8.20.10 local/jira-software:8.20.10
docker tag atlassian/confluence-server:7.19.5 local/confluence-server:7.19.5
```

### 설치 파일
- Atlassian Jira / Confluence의 설치 파일 또는 ZIP 아카이브도 외부망에서 확보해야 합니다.
- Jenkins 설치 파일도 마찬가지입니다.

### 라이선스
- Jira/Confluence는 Atlassian 라이선스(평가판 등)를 확보하여 오프라인 설치 시 사용합니다.
- Jenkins는 오픈 소스이므로 추가 라이선스가 필요 없습니다.

### 내부 프록시 및 사내 CA 인증서
- 내부 프록시가 있는 경우 Docker Desktop에서 `Settings > Resources > Proxies`를 통해 HTTP/HTTPS 프록시를 설정합니다.
- 사내 CA 인증서가 필요한 경우 Windows 인증서 저장소에 인증서를 추가하고 Docker가 이를 신뢰하도록 구성합니다.
- Docker에 내부 레지스트리를 사용하는 경우, `C:\ProgramData\Docker\certs.d\<registry>`에 CA 인증서를 추가합니다.
- Atlassian 제품을 HTTPS로 노출하려면 사내 CA 인증서를 Tomcat 또는 리버스 프록시(Nginx/IIS) 설정에 적용합니다.

## 2단계: 폐쇄망용 Docker Compose 설정

이 저장소에는 `docker-compose.offline.yml`이 준비되어 있습니다.

- 내부망에 저장된 로컬 이미지 `local/jenkins:lts`, `local/jira-software:8.20.10`, `local/confluence-server:7.19.5`를 사용합니다.
- 필요 시 내부 프록시/레지스트리 주소로 이미지 이름을 바꿔도 됩니다.

### 실행 명령
```powershell
docker compose -f docker-compose.offline.yml up -d
```

### 중지 명령
```powershell
docker compose -f docker-compose.offline.yml down
```

## 3단계: 내부망 실행 시 주의 사항

- Windows 방화벽에서 내부 포트를 허용해야 합니다.
- `localhost` 대신 내부망 호스트 이름 또는 IP로 접속할 수 있습니다.
- 포트 충돌 방지를 위해 다른 서비스와 포트를 조정합니다.

## 4단계: 초기 접속 주소

- Jenkins: `http://localhost:8080`
- Jira: `http://localhost:8081`
- Confluence: `http://localhost:8090`

## 5단계: 설치 파일 기반 직접 설치

폐쇄망 환경에서 Docker를 사용할 수 없을 때는 직접 설치도 가능합니다.

1. 외부망에서 다운로드한 설치 파일을 내부망으로 옮깁니다.
2. Windows에서 설치 프로그램을 실행합니다.
3. 설치 도중 포트, 데이터 디렉터리, 서비스 계정을 확인합니다.
4. 설치 완료 후 브라우저에서 접속합니다.

### 직접 설치 시 유의 사항
- Windows에서 설치할 때 `localhost` 대신 내부망 주소를 사용할 경우, hosts 파일 또는 사내 DNS에 서비스를 등록합니다.
- Jira/Confluence 설치 후 `server.xml` 또는 프록시 설정에서 사내 CA 인증서를 적용합니다.
- Jenkins는 Windows 서비스로 설치할 수 있고, 관리자는 플러그인 다운로드를 폐쇄망용으로 사전에 준비해야 합니다.
- 설치 시 네트워크 정책에 의해 외부 인터넷이 차단되어 있으면 초기 설정 단계에서 외부 플러그인 설치를 건너뛰고 내부 저장소를 사용합니다.

## 6단계: 추가 권장 설정

- 내부망 전용 로컬 DNS 또는 호스트 파일을 사용하여 서비스 이름을 고정합니다.
- 사내 인증서가 필요하면 HTTPS 설정을 미리 준비합니다.
- Atlassian 제품의 경우 백업과 데이터 디렉터리 권한 설정을 확인합니다.

---

폐쇄망 환경에 맞춘 추가 항목이나 설치 스크립트가 필요하면 말씀해 주세요.