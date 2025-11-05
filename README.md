# UVM Testbench Project Using UBUS Protocol 
# By Team.SSUVM

### 프로젝트 목적 : UVM Testbench를 이용한 UBUS Protocol VIP 구현
### 프로젝트 구조 : 기본적인 UVM Testbench구조에 Master Vip&Slave VIP가 Bypass DUT에 의해 서로를 검증하는 구조

### 1주차 진행상황 : VIP구조 설계 및 Git환경 설정
### 2주차 진행상황 : Test,Environment및 Transaction구현 완료
### 3주차 진행상황 : 개인 별 Agent 구현 완료
### 4주차 진행상황 : Master&Slave 통합 완료 및 상호작용 검증 중

### 5주차 예정     : Virtual Sequence 사용, 환경 구동
### 6주차 예정     : Functional Coverage 구현 및 측정정
------------------------------------------------
### 개인 branch: 전민태-JMT , 안재현-Jh_branch

### Master agent : 안재현, Slave agent : 전민태

#### 컴파일 및 시뮬레이션 실행 방법
아래 명령어를 통해 프로젝트를 컴파일하고 시뮬레이션을 실행할 수 있습니다.

* 컴파일 및 시뮬레이션 실행
'makefile test = ubus_write_test'

* 파형 확인
'verdi -ssf test.fsdb'


#### UVM 클래스 구조
아래 이미지는 프로젝트에서 사용되는 UVM 클래스 구조의 다이어그램입니다.







## Getting started

To make it easy for you to get started with GitLab, here's a list of recommended next steps.

Already a pro? Just edit this README.md and make it your own. Want to make it easy? [Use the template at the bottom](#editing-this-readme)!

## Add your files

- [ ] [Create](https://docs.gitlab.com/ee/user/project/repository/web_editor.html#create-a-file) or [upload](https://docs.gitlab.com/ee/user/project/repository/web_editor.html#upload-a-file) files
- [ ] [Add files using the command line](https://docs.gitlab.com/topics/git/add_files/#add-files-to-a-git-repository) or push an existing Git repository with the following command:

```
cd existing_repo
git remote add origin http://gitlab.sogang.com/uvm_tb_project/ssuvm.git
git branch -M main
git push -uf origin main
```

## Integrate with your tools

- [ ] [Set up project integrations](http://gitlab.sogang.com/uvm_tb_project/ssuvm/-/settings/integrations)

## Collaborate with your team

- [ ] [Invite team members and collaborators](https://docs.gitlab.com/ee/user/project/members/)
- [ ] [Create a new merge request](https://docs.gitlab.com/ee/user/project/merge_requests/creating_merge_requests.html)
- [ ] [Automatically close issues from merge requests](https://docs.gitlab.com/ee/user/project/issues/managing_issues.html#closing-issues-automatically)
- [ ] [Enable merge request approvals](https://docs.gitlab.com/ee/user/project/merge_requests/approvals/)
- [ ] [Set auto-merge](https://docs.gitlab.com/user/project/merge_requests/auto_merge/)

## Test and Deploy

Use the built-in continuous integration in GitLab.

- [ ] [Get started with GitLab CI/CD](https://docs.gitlab.com/ee/ci/quick_start/)
- [ ] [Analyze your code for known vulnerabilities with Static Application Security Testing (SAST)](https://docs.gitlab.com/ee/user/application_security/sast/)
- [ ] [Deploy to Kubernetes, Amazon EC2, or Amazon ECS using Auto Deploy](https://docs.gitlab.com/ee/topics/autodevops/requirements.html)
- [ ] [Use pull-based deployments for improved Kubernetes management](https://docs.gitlab.com/ee/user/clusters/agent/)
- [ ] [Set up protected environments](https://docs.gitlab.com/ee/ci/environments/protected_environments.html)

***

# Editing this README

When you're ready to make this README your own, just edit this file and use the handy template below (or feel free to structure it however you want - this is just a starting point!). Thanks to [makeareadme.com](https://www.makeareadme.com/) for this template.
