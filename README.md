# Jira, Jenkins, Confluence Windows 실습 가이드

이 리포지토리는 Windows에서 가장 간단하게 Jira, Jenkins, Confluence를 실습할 수 있도록 안내하는 파일을 제공합니다.

## 1단계: 준비하기

### 권장 방법: Docker Desktop 사용
- Windows 10/11에서 WSL2 기반 Docker Desktop 설치
- Windows에서 WSL2가 없다면 관리자 PowerShell에서 다음을 실행 후 재부팅합니다:

```powershell
wsl --install
wsl --set-default-version 2
```

- Microsoft Store에서 Ubuntu 또는 Debian 배포판을 설치합니다.
- Docker Desktop 설치 후 WSL 통합을 활성화하고 Linux 컨테이너 모드를 선택합니다.
- Docker가 정상 동작하는지 확인: `docker version`

### 다른 방법: 직접 설치
- Jenkins: https://www.jenkins.io/download/
- Jira Software: https://www.atlassian.com/software/jira/download
- Confluence: https://www.atlassian.com/software/confluence/download

> Atlassian 제품은 무료 평가판 라이선스 또는 트라이얼 라이선스로 먼저 시작할 수 있습니다.

## 2단계: Docker 방식으로 실습하기 (추천)

### 실행 방법
1. 이 폴더에 있는 `docker-compose.yml` 파일을 준비합니다.
2. PowerShell 또는 터미널에서 이 디렉터리로 이동합니다.
3. 다음 명령을 실행합니다:

```powershell
docker compose up -d
```

4. 서비스가 올라가면 아래 주소로 접속합니다:
- Jenkins: http://localhost:8080
- Jira: http://localhost:8081
- Confluence: http://localhost:8090

5. 초기 관리자 암호 확인:
- Jenkins: `./data/jenkins/secrets/initialAdminPassword`
- Jira/Confluence: 웹 설치 마법사에서 직접 생성

### 데이터 유지
- Jenkins 홈: `./data/jenkins`
- Jira 데이터: `./data/jira`
- Confluence 데이터: `./data/confluence`

### 내부 프록시 및 사내 인증서
- 폐쇄망이나 내부 프록시 환경에서는 Docker Desktop의 프록시 설정을 먼저 확인합니다.
- `Settings > Resources > Proxies`에서 HTTP/HTTPS 프록시를 지정합니다.
- 사내 CA 인증서가 필요한 경우 `C:\ProgramData\Docker\certs.d` 또는 Windows 인증서 저장소에 인증서를 추가합니다.
- Atlassian 웹 설치 시 HTTPS를 사용하고 자체 서명 또는 사내 CA 인증서를 적용하려면 프록시 및 인증서 경로를 미리 준비합니다.

### 서비스 종료
```powershell
docker compose down
```

## 3단계: 간단 실습 순서

### Jenkins
1. `New Item`에서 Freestyle project 생성
2. 빌드 단계에서 `Execute shell` 또는 `Windows batch command` 작성
3. 간단한 `echo Hello Jenkins` 테스트 실행

### Jira
1. 프로젝트 생성
2. 이슈 유형(Task, Bug 등) 생성
3. 스프린트 또는 보드에서 상태 변경

### Confluence
1. `Create` 버튼으로 페이지 생성
2. 문서 템플릿을 선택하거나 간단한 페이지 작성
3. Jira 이슈와 링크하거나 다른 페이지와 연결

## 4단계: 직접 설치 실습

### Jenkins
1. `jenkins.msi` 설치
2. 웹 브라우저에서 `http://localhost:8080` 접속

### Jira / Confluence
1. 설치 파일을 다운로드하거나 외부망에서 가져온 설치 패키지를 내부망으로 이동합니다.
2. Windows에서 설치 프로그램을 실행합니다.
3. 설치 도중 데이터 디렉터리와 포트(8081, 8090 등)를 확인합니다.
4. 설치 후 `http://localhost:8081`과 `http://localhost:8090`으로 접속합니다.

### 직접 설치 시 추가 유의 사항
- Jira/Confluence는 내부 디스크에 충분한 저장 공간을 확보합니다.
- 서비스 계정으로 실행하거나 Windows 서비스로 구성할 수 있습니다.
- 사내 CA 인증서를 사용하려면 설치 후 Tomcat 또는 SSL 프록시 설정에서 인증서를 등록합니다.
- 방화벽에서 해당 포트를 허용하고, DNS/hosts 파일에 서비스 이름을 등록하면 내부 접속이 쉬워집니다.

## 5단계: 간단한 팁

- Jira와 Confluence는 동일 시스템에 설치 시 포트 충돌을 피하십시오.
- Docker 방식은 빠르게 시작하고 종료하기에 가장 좋습니다.
- 실습용으로는 Trial 라이선스가 충분합니다.

## 6단계: 정리

```powershell
docker compose down
```

필요하면 이 파일을 기반으로 추가 스크립트나 설명을 더 만들어드릴게요.
