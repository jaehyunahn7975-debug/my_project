# UVM Testbench Project Using UBUS Protocol 
# By Team.SSUVM

### 프로젝트 목적 : UVM Testbench를 이용한 UBUS Protocol VIP 구현
### 프로젝트 구조 : 기본적인 UVM Testbench구조에 Master Vip&Slave VIP가 Bypass DUT에 의해 서로를 검증하는 구조

### 1주차 진행상황 : VIP구조 설계 및 Git환경 설정
### 2주차 진행상황 : Test,Environment및 Transaction구현 완료
### 3주차 진행상황 : 개인 별 Agent 구현 완료
### 4주차 진행상황 : Master&Slave 통합 완료 및 상호작용 검증 중

### 5주차 예정     : Virtual Sequence 사용, 환경 구동
### 6주차 예정     : Functional Coverage 구현 및 측정

|  주차 |  구분 | 내용 요약                             | 주요 산출물/포인트                                  |
| --: | :-: | --------------------------------- | ------------------------------------------- |
| 1주차 |  진행 | VIP 구조 설계, Git 환경 설정              | 리포지토리/브랜치 전략 수립, 기본 디렉터리 트리                 |
| 2주차 |  진행 | Test, Environment, Transaction 구현 | `ubus_transfer`, 기본 `env/test` 스켈레톤, 컴파일 통과 |
| 3주차 |  진행 | 개인별 Agent 구현 완료                   | `master_agent`, `slave_agent` 클래스/포트 배선     |
| 4주차 |  진행 | Master & Slave 통합, 상호작용 검증 중      | 시퀀서–드라이버 TLM 연결, 모니터 AP 이벤트 확인              |
| 5주차 |  예정 | Virtual Sequence로 환경 구동           | Top-level virtual seq 설계/기본 시나리오 실행         |
| 6주차 |  예정 | Functional Coverage 구현 및 측정       | 커버그룹/크로스 정의, 커버리지 리포트 산출                    |

------------------------------------------------
### 개인 branch: 전민태-JMT , 안재현-Jh_branch

### Master agent : 안재현, Slave agent : 전민태

#### 컴파일 및 시뮬레이션 실행 방법
아래 명령어를 통해 프로젝트를 컴파일하고 시뮬레이션을 실행할 수 있습니다.

* 컴파일 및 시뮬레이션 실행
'makefile test = ubus_write_test'

* 파형 확인
'verdi -ssf test.fsdb'

**File Tree구조
```
.
├─ master_vip/
│  ├─ ubus_master_agent.sv
│  ├─ ubus_master_env.sv
│  ├─ ubus_master_driver.sv
│  ├─ ubus_master_monitor.sv
│  ├─ ubus_master_sequencer.sv
│  ├─ ubus_master_sequence.sv
│  ├─ ubus_master_read_word_seq.sv
│  └─ ubus_master_write_word_seq.sv
├─ slave_vip/
│  ├─ ubus_slave_agent.sv
│  ├─ ubus_slave_env.sv
│  ├─ ubus_slave_driver.sv
│  ├─ ubus_slave_monitor.sv
│  ├─ ubus_slave_sequencer.sv
│  └─ ubus_slave_sequence.sv
├─ tb/
│  ├─ ubus_if.sv
│  ├─ ubus_transfer.sv
│  ├─ ubus_env.sv
│  ├─ ubus_agent_pkg.sv
│  ├─ ubus_env_pkg.sv
│  ├─ ubus_test_pkg.sv
│  ├─ ubus_read_test.sv
│  ├─ ubus_write_test.sv
│  └─ ubus_tb_top.sv
└─ sim/
   └─ Makefile
```


#### UVM 클래스 구조
```
아래 이미지는 프로젝트에서 사용되는 UVM 클래스 구조의 다이어그램입니다.
     +------------------------- ubus_env -------------------------+
     |                                                            |
     |   +---------------+                 +----------------+     |
     |   | ubus_master_  |                 | ubus_slave_    |     |
     |   |     env       |                 |     env        |     |
     |   |  +---------+  |                 |  +---------+   |     |
     |   |  | agent   |  |                 |  | agent   |   |     |
     |   |  |  +----+ |  |                 |  |  +----+ |   |     |
Seq<===>|==>|  |sqr |====|== master drv ==>BUS<== slave ==|<==|===|<== Seq
     |   |  |  +----+ |  |                 |  |  +----+ |   |     |
     |   |  |  +----+ |  |                 |  |  +----+ |   |     |
     |   |  |  |drv | |  |                 |  |  |drv | |   |     |
     |   |  |  +----+ |  |                 |  |  +----+ |   |     |
     |   |  |  +----+ |  |                 |  |  +----+ |   |     |
     |   |  |mon(ap) |===> (optional SCB)  |  |mon(ap) |===> ...   |
     |   |  +---------+  |                 |  +---------+   |     |
     |   +---------------+                 +----------------+     |
     +------------------------------------------------------------+


```
Master: ubus_master_sequencer ⇄ ubus_master_driver(주소/사이즈/RW 구동, 읽기 데이터 수집)

Slave: ubus_slave_monitor → request_fifo → ubus_slave_sequence → ubus_slave_driver(읽기/쓰기 응답 구동

## Test & Sequence

| 구성요소                         | 목적                     | 비고                                                                      |
| ---------------------------- | ---------------------- | ----------------------------------------------------------------------- |
| `ubus_read_test`             | 시스템 레벨 읽기 테스트          | 마스터 `ubus_master_read_word_seq`, 슬레이브 `ubus_slave_sequence`를 기본 시퀀스로 연결 |
| `ubus_write_test`            | 시스템 레벨 쓰기 테스트          | 마스터 `ubus_master_write_word_seq` 연결                                     |
| `ubus_master_read_word_seq`  | `addr`에서 4비트(워드) 읽기 수행 | 드라이버의 `put_response()`를 통해 응답 수신 후 `get_response()`로 수령                 |
| `ubus_master_write_word_seq` | `addr`로 4비트(워드) 쓰기 수행  | 일반적으로 응답이 필요 없음(로그만 출력 가능)                                              |
| `ubus_slave_sequence`        | FIFO의 요청을 소비해 `rsp` 생성 | 읽기: 메모리 모델에서 데이터 채움 / 쓰기: 메모리 업데이트 후 `start_item/finish_item(rsp)`      |

## 🔗 데이터 흐름(핵심 경로)

Master(READ)
ubus_master_read_word_seq.body() → start_item(req)/finish_item(req)
→ ubus_master_driver.get_next_item(tr) → 주소/RW 구동 → 비트-비트 샘플링 → put_response(tr)
→ ubus_master_read_word_seq.get_response(rsp)

Slave
ubus_slave_monitor(버스 관측) → request_aport.write(req)
→ uvm_tlm_analysis_fifo in ubus_slave_sequencer → ubus_slave_sequence.body(): get(req)
→ rsp 구성 → start_item(rsp)/finish_item(rsp) → ubus_slave_driver.get_next_item(rsp)
→ 읽기/쓰기 응답을 버스에 구동


## 🚀 빠른 시작
필요 환경

Synopsys VCS (테스트 버전: 2023.12-SP2-8)

UVM-1.2 (-ntb_opts uvm-1.2)

(옵션) Verdi (FSDB 뷰잉)

### 시뮬레이션 폴더 진입
cd sim

### 기본 테스트(Makefile 설정값) 빌드/실행
make all

### 컴파일만
make compile

### 사용자 지정 테스트/시드/verbosity
make run test=ubus_read_test  seed=1  verbosity=UVM_MEDIUM

### 쓰기 테스트
make run test=ubus_write_test

### 매 실행마다 랜덤 시드
make random test=ubus_read_test

### 정리
make clean

### 유용한 옵션

+UVM_PHASE_TRACE – UVM 페이즈 타임라인 출력

+UVM_VERBOSITY=UVM_HIGH – 로그 상세화

+ntb_random_seed=<N> 또는 +ntb_random_seed_automatic

### 웨이브 덤프
// tb/ubus_tb_top.sv

$fsdbDumpfile("test.fsdb");

$fsdbDumpvars(0, ubus_tb_top);

### Verdi 실행
verdi -ssf test.fsdb &

### 🛠 페이즈/트랜잭션 로깅 팁
make run test=ubus_read_test plus="+UVM_PHASE_TRACE" verbosity=UVM_MEDIUM

### 권장 위치:

Test/Env/Agent: build_phase, connect_phase, end_of_elaboration_phase, start_of_simulation_phase, report_phase

Driver: run_phase( get_next_item 전/후, item_done 후), drive_transfer 내부 READ/WRITE 분기

Monitor: 요청 캡처 시점, analysis 포트/FIFO로 publish 시점

Sequence: pre_start, body( start_item/finish_item 전/후, get_response ), post_start

Scoreboard: write() 수신, report_phase 집계

### 🧩 핵심 설정

#### Virtual Interface 주입(모든 컴포넌트 공통):

uvm_config_db#(virtual ubus_if)::set(null, "*", "vif", vif);


#### 기본(Default) 시퀀스 연결:

uvm_config_db#(uvm_object_wrapper)::set(this,
  "env.master_env.master_agent.sequencer.run_phase",
  "default_sequence", ubus_master_read_word_seq::type_id::get());

uvm_config_db#(uvm_object_wrapper)::set(this,
  "env.slave_env.slave_agent.sequencer.run_phase",
  "default_sequence", ubus_slave_sequence::type_id::get());


## ❗️트러블슈팅

Response queue overflow (Sequencer)
READ 플로우에서 get_response(rsp)를 반드시 호출하여 응답 큐를 비워주세요.
WRITE 플로우에서는 드라이버가 put_response()를 호출하지 않도록 합니다(응답 불필요).

Null object access (시퀀스 내부)
객체 생성 누락 확인:
req = ubus_transfer::type_id::create("req");
rsp = ubus_transfer::type_id::create("rsp");

### 버스 활동이 없음
체크리스트:

+UVM_PHASE_TRACE로 run_phase 실행 여부 확인

vif 주입(DB 경로 *) 확인

TLM 연결:
driver.seq_item_port ↔ sequencer.seq_item_export
monitor.request_aport → sequencer.request_fifo.analysis_export

테스트에서 올바른 기본 시퀀스 경로 사용 여부 확인

### 🤝 협업 포인트

Master/Slave VIP는 독립 개발 가능, env 레벨에서 조립(컴포지션)

버스 요청은 모니터가 관측하여 슬레이브 시퀀서 FIFO로 전달

스코어보드 연결(item_collected_port)을 통해 E2E 데이터 검증 확장 가능



#### readme기본문법, 지울예정정
----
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
