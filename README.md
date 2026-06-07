# 감정의 온도 (2ndProject)

카카오톡 대화 데이터를 업로드해 상대방과의 대화 패턴, 감정 분포, 주요 감정 키워드, 관계도를 시각화하는 Java/JSP 기반 웹 프로젝트입니다.

프로젝트명은 `2ndProject`이며, Eclipse Dynamic Web Project 형태로 구성되어 있습니다.

## 주요 기능

- 회원가입 및 로그인
- 카카오톡 대화 파일 업로드
- 외부 분석 서버를 통한 대화 데이터 분석
- 감정 온도 표시
- 기쁨, 분노, 슬픔, 걱정 감정 비율 시각화
- 감정별 주요 키워드 출력
- 상대방별 관계도 버블 차트 표시
- 분석 결과를 Oracle DB에 저장
- 감정 사전 설문 화면 제공

## 기술 스택

- Java
- JSP / Servlet
- HTML / CSS / JavaScript
- jQuery
- D3.js
- Oracle Database
- JDBC
- Apache Tomcat 7
- Eclipse Dynamic Web Project

## 프로젝트 구조

```text
2ndProject/
├── src/
│   └── conn/
│       ├── controller/
│       │   ├── DataMemory.java
│       │   ├── DataSave.java
│       │   ├── JoinService.java
│       │   ├── LoginService.java
│       │   └── LogoutService.java
│       └── model/
│           ├── dataDAO.java
│           ├── dataDTO.java
│           ├── memberDAO.java
│           └── memberDTO.java
├── WebContent/
│   ├── home.jsp
│   ├── login.jsp
│   ├── join.jsp
│   ├── data.jsp
│   ├── memory.jsp
│   ├── dictionary.jsp
│   ├── 2ndproject.sql
│   ├── css/
│   ├── js/
│   ├── img/
│   ├── graph/
│   └── WEB-INF/
│       └── lib/
│           ├── ojdbc6.jar
│           └── cos.jar
└── build/
    └── classes/
```

## 화면별 설명

| 파일 | 설명 |
| --- | --- |
| `home.jsp` | 메인 화면입니다. 로그인 상태에 따라 메뉴를 표시합니다. |
| `login.jsp` | 로그인 화면입니다. `LoginService`로 로그인 요청을 보냅니다. |
| `join.jsp` | 회원가입 화면입니다. `JoinService`로 회원 정보를 저장합니다. |
| `data.jsp` | 카카오톡 대화 파일 업로드, 분석 결과 출력, 결과 저장 기능을 담당합니다. |
| `memory.jsp` | 관계도 데이터를 요청하고 버블 차트로 표시합니다. |
| `dictionary.jsp` | 감정 사전 설문 화면입니다. |
| `graph/temperature.jsp` | 감정 온도를 숫자로 표시합니다. |
| `graph/dot.jsp` | 감정별 수치와 키워드를 원형 게이지로 표시합니다. |
| `graph/bubble.jsp` | 관계도를 버블 차트로 표시합니다. |

## 주요 Servlet

| Servlet | URL | 역할 |
| --- | --- | --- |
| `JoinService` | `/JoinService` | 회원가입 처리 |
| `LoginService` | `/LoginService` | 로그인 처리 및 세션 저장 |
| `LogoutService` | `/LogoutService` | 로그아웃 처리 |
| `DataSave` | `/DataSave` | 분석 결과를 DB에 저장 |
| `DataMemory` | `/DataMemory` | 회원 데이터를 세션에 저장한 뒤 메인으로 이동 |

## 데이터베이스

Oracle DB를 사용합니다. 테이블 생성 SQL은 아래 파일에 있습니다.

```text
WebContent/2ndproject.sql
```

생성되는 주요 테이블은 다음과 같습니다.

- `kakaomember`: 회원 정보
- `kakaodata`: 대화 시간대 및 대화량 정보
- `emotion`: 감정별 수치
- `keyword`: 감정별 주요 키워드
- `kakaoresult`: 감정 온도 결과
- `saveinfo`: 저장 정보

현재 DAO의 DB 접속 정보는 다음과 같이 하드코딩되어 있습니다.

```java
String db_url = "jdbc:oracle:thin:@localhost:1521:xe";
String db_id = "hr";
String db_pw = "hr";
```

실행 환경에 맞게 `dataDAO.java`, `memberDAO.java`의 DB 접속 정보를 수정해야 합니다.

## 실행 방법

1. Eclipse에서 저장소 루트 폴더를 Dynamic Web Project로 가져옵니다.
2. Apache Tomcat 7 런타임을 설정합니다.
3. Oracle DB를 실행합니다.
4. `WebContent/2ndproject.sql`을 실행해 필요한 테이블을 생성합니다.
5. `WebContent/WEB-INF/lib`에 포함된 JDBC 드라이버가 빌드 경로에 잡혀 있는지 확인합니다.
6. Tomcat 서버에 프로젝트를 추가하고 실행합니다.
7. 브라우저에서 아래 주소로 접속합니다.

```text
http://localhost:8080/2ndProject/home.jsp
```

Tomcat context path 설정에 따라 URL은 달라질 수 있습니다.

## 외부 분석 서버

대화 파일 분석과 관계도 데이터 요청은 JSP에서 외부 서버로 전송됩니다.

```text
http://118.40.82.69:9000/predict
http://118.40.82.69:9000/timefile
```

이 서버가 동작하지 않으면 파일 분석 결과나 관계도 결과가 정상적으로 표시되지 않을 수 있습니다.

## 분석 데이터 흐름

1. 사용자가 `data.jsp`에서 카카오톡 대화 파일을 선택합니다.
2. 파일이 외부 분석 서버의 `/predict` 엔드포인트로 전송됩니다.
3. 분석 서버가 감정 온도, 감정별 수치, 키워드 등을 쿼리 파라미터로 반환합니다.
4. `data.jsp`가 반환된 값을 세션의 `dataDTO` 객체에 저장합니다.
5. 사용자가 상대방 이름을 입력하고 저장하면 `DataSave`가 DB에 저장합니다.
6. 저장 후 `dictionary.jsp`로 이동합니다.

## 참고 사항

- 일부 JSP 파일은 UTF-8/EUC-KR 인코딩이 섞여 있어 한글이 깨져 보일 수 있습니다.
- DB 접속 정보가 코드에 직접 작성되어 있어 배포 환경에서는 설정 파일이나 환경 변수로 분리하는 것이 좋습니다.
- `DataSave.java`에서 `dao.keyword(keyword)`가 두 번 호출되고 있어 중복 저장 가능성이 있습니다.
- `dataDAO.kakaoresult()`는 `kakaoresult` 테이블이 아닌 `keyword` 테이블에 insert하도록 작성되어 있어 확인이 필요합니다.
- `memberDAO.Update()`의 SQL은 실제 테이블명과 컬럼명이 맞지 않아 수정이 필요할 수 있습니다.
- `build/classes`에는 컴파일된 `.class` 파일이 포함되어 있습니다.

## 라이선스

별도 라이선스 파일은 포함되어 있지 않습니다.
