# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 목표
- zappit Flutter 프로젝트, zappit_extension을 모두 구현한다.
- zapit_web에 Privacy, Terms 페이지를 만든다, 메인 랜딩 페이지는 비워둔다.
- zapit_web은 Svelte로 구현한다.


## 저장소 구성

Zappit은 폰(Flutter 앱)으로 컴퓨터 브라우저의 영상 재생을 제어하는 리모컨이다. 형제 디렉터리 네 개가 함께 동작한다.

- `zappit/` (이 저장소): Flutter 앱. 리모컨 역할.
- `../zappit_extension/`: 브라우저 확장(WXT + Svelte 5 + TypeScript). 영상 페이지를 실제로 제어한다. 구조는 아래 "확장 구조" 참고.
- `../zappit_firebase/`: Firestore 규칙(`firestore.rules`), RTDB 규칙(`database.rules.json`), Cloud Functions(`functions/index.js`, Node 22). `onUserCreated`, `onUserDeleted`, callable `delete_account`(앱에서 계정 삭제 시 호출), callable `ably_token`(Ably 토큰 발급), callable `pair_start`·`pair_claim`(QR 연결, `functions/pairing.js`), callable `pro_preview_start`(Pro preview 시작, 폰당 한 번, `functions/device.js`), callable `selector_hits`(확장 셀렉터 중 아직 맞는 것: 셀렉터·목록마다 마지막으로 맞은 날만 Firestore `selectorStats`·`selectorKeyStats`에, 문서당 하루 1회 쓰기. `functions/selector-stats.js`. 정리는 `functions/scripts/unused-selectors.mjs`), callable `subscribe`(예전 zappit.tv 랜딩 맨 아래 "출시 소식 받기" 이메일을 Resend 연락처에 추가. 런칭 후 랜딩에서 폼을 뺐다(컴포넌트·함수는 그대로), `functions/newsletter.js`. 웹 App Check(reCAPTCHA Enterprise) 1회용 토큰 필수, Resend API 키는 Secret Manager `RESEND_API_KEY`, 연락처는 Resend 세그먼트 "Zappit news"에도 들어감(ID는 `index.js` 상수). 웹 설정값은 `zappit_web/src/lib/newsletter.ts`, 비어 있으면 폼을 숨김).
- `../zappit_web/`: zappit.tv 정적 사이트(SvelteKit + Tailwind, Render). 랜딩(`/`, 리모컨 데모)·가이드(`/guide`)·FAQ(`/faq`)·약관. 디자인은 `../zappit_assets/docs/design/web/`(HANDOFF.md). `/tutorial`·`/qna`는 쿼리(`?embed=1`)를 유지한 채 `/guide`·`/faq`로 보낸다. 문구는 `src/lib/i18n/messages/`.
- `../zappit_assets/`: 디자인 시안·DS(`docs/design/`), 앱↔확장 메시지 규격(`protocol/README.md`, `protocol/fixtures/`), 이미지, 사운드, Firebase 설정 파일 원본.


## 명령어

Flutter 앱 (`zappit/`):
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # *.g.dart, *.freezed.dart 재생성 (개발 중엔 watch)
flutter analyze
flutter test                                                  # 전체
flutter test test/playback_math_test.dart --plain-name "<이름>" # 단일 테스트
flutter run
flutter run -t lib/dev/preview_main.dart --dart-define=SCENARIO=main   # 가짜 데이터로 화면 미리보기
```
- 코드 생성 대상: `@riverpod`/`@Riverpod` provider, freezed 모델, json_serializable. 생성 파일은 커밋한다.
- 다국어: `flutter_intl`. 원본은 `lib/l10n/intl_en.arb`, 번역은 같은 폴더 `intl_<언어>.arb` 21개(문구를 추가·수정하면 모든 언어 파일에 같이 반영한다. 말투·용어는 웹 번역 `zappit_web/src/lib/i18n/messages/`와 맞춘다: 웹이 앱 메뉴 이름을 인용하므로 두 곳이 같아야 한다). 기기 언어 선택은 `shared/l10n/app_locale.dart`(`zh_TW`·`zh_HK`처럼 문자 체계가 없는 중국어는 번체로, 없는 언어는 영어). iOS는 `Info.plist`의 `CFBundleLocalizations`에도 언어가 있어야 한다. arb를 고친 뒤 `dart run intl_utils:generate`(또는 Flutter Intl IDE 플러그인)로 `lib/generated/`를 다시 만든다. `lib/generated/`는 손으로 고치지 않는다. 화면에 보이는 문구(접근성 라벨·스낵바·알림 포함)는 하드코딩하지 않고 모두 arb에 키(설명 `description` 포함)로 넣는다. 위젯에서는 `S.of(context)`, 컨텍스트가 없는 곳은 `getIt<S>()`. 숫자·이름이 들어가는 문장은 문장 통째로 placeholder를 쓴다(조각을 이어 붙이지 않음). 브랜드·사이트 이름(Zappit, YouTube, Netflix…)은 번역하지 않고, 일반 사이트 "Web"만 `Site.label(s)`(`shared/l10n/site_label.dart`). 로그·디버그 전용 문구는 제외. `lib/generated/`는 분석에서 제외(`analysis_options.yaml`).
- 테스트: `test/protocol_fixtures_test.dart`가 `../zappit_assets/protocol/fixtures`를 읽는다(앱과 확장이 같은 파일로 메시지 규격을 검증).
- 화면 미리보기: `lib/dev/preview_main.dart`는 실제 앱에 포함되지 않는 개발용 진입점이다. 시나리오(main, ad, live, ab, upnext, pick, home, nfhome, playlist, netflix, shorts, tiktok, photo, web, disconnected, nobrowser, nothing, more, sites, settings, pro, pair, scan, tabs, episodes)별로 provider를 가짜 데이터로 덮어써서 디자인 PNG와 비교한다. 시뮬레이터에 한 번 빌드해 두면 앱 컨테이너의 `tmp/scenario.txt`에 시나리오 이름을 쓰고 다시 실행해 바꿀 수 있다. `<시나리오>@fold`(예: `main@fold`)는 어느 시뮬레이터에서든 1040×744 캔버스(폴더블 안쪽 화면)로 그린다. 시작 5초 뒤 앱 화면을 `tmp/shot.png`로 저장한다. 미리보기 빌드 뒤에는 `flutter build ios --config-only --no-codesign`으로 Xcode의 `FLUTTER_TARGET`을 `lib/main.dart`로 되돌린다.

확장 (`../zappit_extension/`, `.env` 필요: `VITE_FIREBASE_*`(`VITE_FIREBASE_DATABASE_URL` 포함). 항목은 `.env.example` 참고):
```bash
npm run dev       # Chrome 개발 모드 (dev:firefox)
npm run build     # build:firefox, zip
npm run build:safari   # Safari MV2 → .output/safari-mv2 (Xcode 컨테이너 프로젝트 ../zappit_safari가 이 폴더를 참조. 빌드 후 Xcode에서 Run)
npm run check     # svelte-check 타입 검사
npm test          # vitest (프로토콜 fixtures, lrud 이동 판정, 사이트 판별, 셀렉터, 챕터 파싱)
npx vitest run src/lib/lrud.test.ts -t "<이름>"   # 단일 테스트
```

Cloud Functions (`../zappit_firebase/functions/`): `npm run serve`(에뮬레이터), `npm run deploy`, `npm run logs`.
규칙·호스팅 배포 (`../zappit_firebase/`): `firebase deploy --only database`, `--only firestore:rules`, `--only hosting`(확장의 원격 셀렉터 JSON `hosting/selectors/v1.json`, 사용법은 같은 폴더 README).


## Flutter 앱 구조

구조는 Riverpod 기반 Feature-Driven 아키텍처 + 단방향 데이터 흐름으로 확정했다. UseCase·Mapper 같은 Clean Architecture 계층은 만들지 않는다. 상세는 Notion Dev Strategies > App Architecture.

- 흐름: UI → 상태 Provider → Repository/Service → (Ably 채널 `zappit:{uid}` | RTDB `session/{uid}` | Firestore `users/{uid}/browserTabs/{instanceId}` | 폰 SharedPreferences 설정).
- 폴더:
  - `lib/protocol/`: 앱↔확장 메시지 모델(`RemoteCommand`, `TargetInfo`, `SiteState`, `Ack`, `PlaybackSnapshot`, `BrowserInstance`, `BrowserTab`). 규격은 `../zappit_assets/protocol/README.md`.
  - `lib/core/realtime/`: `RealtimeService`(Ably 연결), `zappit_channel.dart`(채널, 이벤트 버스, `BrowserPresence`: 포그라운드에서 presence enter / 백그라운드에서 leave), `command_bus.dart`.
  - `lib/core/firebase/`: RTDB `session` 스트림과 선택(`session_repository.dart`), 탭 목록(`browser_tabs_repository.dart`).
  - `lib/core/storage/`: SharedPreferences(`preferences.dart`)와 리모컨 설정(`user_settings_repository.dart`: 탐색 간격, A-B 횟수, 자막 크기, 꾹 누르기 배속, Voice Control, 즐겨찾기 사이트·카테고리. 키 `remoteSettings`에 JSON 하나. 폰마다 따로이고 다른 브라우저에 연결해도 그대로, 앱을 지우면 사라짐).
  - `lib/core/theme/app_tokens.dart`: 디자인 토큰(`context.tokens`)과 글자 스타일(`AppText`). 다크 테마만 있다.
  - `lib/shared/widgets/ds/`: DS 컴포넌트 위젯(`Zp*`). `ds.dart` 하나로 import.
  - `lib/features/`: `auth`, `shell`(하단 탭 Remote·Tabs·More), `connection`(연결 상태. 계정에 브라우저가 하나라 선택 화면 없음, 선택이 비면 온라인 브라우저를 자동 선택), `remote`(리모컨 화면·블록·시트·컨트롤러), `tabs`, `settings`(More, 리모컨 설정 모달), `sites`(Supported sites 화면: 위 Favorites(순서 변경, 별로 해제·Undo), 아래 전체 사이트 A→Z(별로 추가). 즐겨찾기 `UserSettings.favoriteSites`(폰 설정)는 사용자가 바꿨을 때만 저장(없으면 `UserSettings.defaultFavorites`, 예전 `siteOrder`가 있으면 그 순서). 사이트 띠(`SiteStrip`, Nothing Playing·Tabs, 제목 "Favorites")는 즐겨찾기만 그 순서로, 없으면 숨김. 사이트 홈 URL), `purchase`(Pro 화면과 `isPro`), `onboarding`(첫 실행 온보딩(`onboarding_page.dart`, 디자인 OB-0·OB-1·OB-2): Welcome → 1단계 → 2단계, QR 화면 직전, 완료하거나 폰이 한 번 연결되면 다시 안 보임(`Preferences.onboardingDone`). QR 화면(`pair_page.dart`, 디자인 OB-3: 로고 없음, 제목 → 툴바 애니메이션 `ob3_animation.dart`(3.2초) → 설명 → 빈 공간 → 카메라 → 텍스트 링크)의 "How to install the extension" 링크도 이 온보딩을 연다(`/install-guide`, 연결된 폰의 모달에서도. Done은 QR 화면으로 돌아감)(Welcome 없이 1단계부터, 1단계에 뒤로 버튼). QR 화면 설명 문구는 온보딩 2단계와 같은 키(`onboarding2Body`). 애니메이션은 `widgets/ob*_animation.dart`(Welcome은 `ob0_animation.dart`, 화면 폭 전체·카드 없음)가 디자인 CSS keyframes(`docs/design/onboarding-animations.md`)를 `kf()`로 옮긴 것), `share_intent`, `voice`(인터페이스만).
- 명령은 모두 `RemoteController`(`features/remote/controllers/remote_controller.dart`)의 메서드 → `RemoteCommand` → `CommandBus`로 보낸다. CommandBus가 `requestId`·`targetInstanceId`·`schema_version`·`timestamp`를 붙이고 'ack'를 기다린다. 4초 안에 응답이 없으면 상단 스낵바("Browser not responding"), 실패 ack는 스낵바. 스낵바(`AppNotice.snack`)도 모두 화면 위에 띄운다(아래는 리모컨 버튼을 가림).
- 화면 상태는 `remoteModeProvider` 하나가 계산한다(disconnected · waiting · nothing · home · playing). YouTube 종료 화면은 `endScreenModeProvider`. glass 뷰(연결 안 됨, Up next, 다음 영상 고르기)는 `glass_overlays.dart`.
- 블록은 사이트 이름이 아니라 'target' 이벤트의 capability로 보여줄지 정한다(`remote_page.dart`의 `_PlayingBlocks`).
- 상단 사이트 배지(`ZpSiteBadge`): 지원 사이트는 브랜드 로고·이름, 일반 사이트(`generic`)는 'target'의 `host`(`tving.com`, `www.`·`m.` 제외)와 탭 favicon(`favIconUrl`, Safari는 확장에 주지 않아 content script가 페이지의 아이콘 링크를 읽는다(`page-icon.ts`), 원 없이 그대로 26px. 없거나 못 불러오면 Tabs 목록과 같이 도메인 첫 글자 원). `host`가 없는 옛 확장이면 "Web". 확장이 주소를 읽을 수 없는 탭(`none`, 새 탭·`chrome://`)도 "Web", 대상 탭이 없거나(창 최소화) 연결이 안 됐으면 가운데를 비운다.
- Netflix 상세 팝업(`/browse?jbv=<id>`, 줄 카드의 Play나 마우스로 열림): 열리면 D-pad 포커스가 팝업의 재생 버튼으로 가고, 팝업 안의 재생 버튼·회차·추천작만 오간다(시즌 선택은 건너뜀, state `detailsOpen`). 앱은 Categories 대신 Close(`close_details`, 닫으면 원래 카드로)와, 시리즈(`isSeries`)면 그 왼쪽에 Episodes(그 시리즈의 `get_episodes`)를 보여준다.
- Netflix Skip Intro / Skip Recap(Pro, capability `skip_intro`): Netflix 웹 버튼은 몇 초 뒤 사라지지만 인트로는 계속 재생된다. 앱 버튼은 웹 버튼이 보이는 동안, 또는 재생 위치가 메타데이터 `skipMarkers`(에피소드별 `credit` 인트로·`recap` 리캡, ms, 끝이 0/null이면 없음)의 구간 안일 때(끝 1초 전까지) 보인다(state `skipIntro`, 리캡이면 `skipRecap` → 문구 "Skip Recap"). 누르면 웹 버튼이 있으면 클릭, 없으면 구간 끝으로 seek(`netflix.ts` `currentSkip`). 구간 값이 없는 작품(The Witcher 등)도 많고 리캡 값은 드물다.
- Netflix Categories: Netflix 홈(capability `categories`)의 D-pad 위 버튼 → 바텀시트(`categories_sheet.dart`, Supported sites와 같은 구조: 위 Favorites(순서 변경, 별로 해제·Undo, `UserSettings.favoriteCategories` 장르 코드, 기본은 비어 있음), 아래 All categories A→Z(별로 추가). 그룹 제목은 보여주지 않는다)에서 장르를 고르면 `go_genre {code}` → 확장의 Netflix 어댑터가 같은 탭에서 `/browse/genre/<code>`로 이동한다. 목록은 `assets/data/netflix_categories.json`(그룹 → 장르, 언어별 이름). 이름은 Netflix 공식 명칭이며 `tool/netflix_categories/collect.py`가 Netflix 장르 페이지의 `og:title`에서 모은다(코드와 그룹은 같은 폴더 `seed.json`: netflix-codes.com 코드 중 한국에서 Netflix가 이름을 준 112개를 성격별 16개 그룹으로 직접 나눴다. 한 장르가 여러 그룹에 들어갈 수 있다). Netflix는 접속 국가(IP)에서 제공하는 언어만 돌려주므로 한국에서는 ko·en만 모인다(공개 페이지 제목의 "시청하기"는 실제 Netflix 화면에 없으므로 뺀다). 나머지 12개 언어(es fr de it tr ar ja zh-Hans zh-Hant vi id th)는 한국어·영어 이름을 참고해 직접 번역해 넣었다. 그 나라에서(VPN) 스크립트를 다시 실행하면 공식 이름으로 바뀐다. 앱 로케일 대신 기기 언어(`netflixCategoryLanguage`)로 이름을 고르고 없으면 영어. 검색은 표시 이름과 영어 이름 둘 다.
- 숏폼 채널 버튼·제목(Pro, capability `channel`): Shorts·TikTok·Reels도 제목 위에 채널 버튼. Shorts는 아바타+`@핸들`, YouTube와 같은 탭 시트(탭 목록은 핸들을 YouTube `navigation/resolve_url`로 채널 ID로 바꿔 읽음). TikTok은 아바타+닉네임+`@아이디`, Reels는 아바타+아이디이고 탭하면 바로 프로필(TikTok `/@아이디`, Instagram `/아이디/reels/`)로 이동(⌄ 없음). 그 페이지는 둘러보기 페이지라 D-pad(Pro)로 영상 카드를 고르고, 고른 영상은 페이지 위 모달(TikTok `/@아이디/video/…`, Instagram 대화창 `/reel/…`)로 열린다. 모달은 좌우 화살표지만 앱 레일은 상하 그대로(이전/다음). Back(브라우저 뒤로)으로 모달을 닫으면 방금 고른 카드가 다시 선택된다. 제목 줄은 Shorts 제목, TikTok·Reels 영상 설명. TikTok·Reels는 상단에 Home·Back 바(Pro, capability `home`, `youtube_menu.dart`의 `hasTopMenu`): Home은 사이트를 처음 연 것처럼 다시 연다(TikTok For You, `instagram.com/reels/`). TikTok 채널 이동은 페이지 안 프로필 링크 클릭(페이지가 그대로라 사용자가 전에 한 클릭이 유지되어 소리 재생이 막히지 않음). D-pad로 고른 영상이 그래도 멈춰 있으면(Chrome 자동재생 정책) 음소거로 재생하고 `sound_blocked`. TikTok은 재생 중인 `<video>`를 투명하게 두고 캔버스(`tt-vod-sr-wrap`)로 그리는 경우가 있어, 영상 선택은 화면 면적이 가장 큰 영상(`tiktokVideo`). Instagram 카드 테두리는 링크가 인라인이라 감싸는 블록에 붙인다. 페이지에서 읽는 코드는 확장 `shortform-info.ts`(Instagram은 고정 속성이 없어 영상 주변의 계정 링크 위치로 찾는다).
- YouTube 채널 버튼(Pro, capability `channel`): 감상 페이지 리모컨에서 제목 바로 위에 채널 아이콘·이름·구독자 수(state `channel`, 확장이 `ytd-video-owner-renderer`에서 읽음). 확장이 감상 페이지에서 YouTube browse API(`/youtubei/v1/browse`, MAIN world `yt.channelTabs`, 채널별 캐시)로 채널의 탭 목록을 미리 읽어 `channel.tabs`로 보내고, 시트(Home·Videos·Shorts·Live·Playlists)는 채널에 있는 탭만 보여준다(모르면 전부). 고르면 `go_channel {tab}` → 확장이 그 탭 endpoint로 바로 이동(`yt.navigateChannel`, 새로고침 없음. Live는 `/streams`). 탭 목록을 못 읽었으면 채널로 간 뒤 채널 페이지 데이터에서 탭을 찾는다(`yt.navigateOwner`·`yt.navigateChannelTab`, 브리지가 없으면 URL로 이동). 채널 페이지는 둘러보기 페이지라 앱이 D-pad가 되고 영상을 재생할 때까지 유지된다. 두 채널 이상의 협업 영상("A and B", 겹친 아바타)은 페이지에 채널 이름·링크가 없어서 확장이 owner의 협업 대화상자 데이터에서 채널들을 읽어(`yt.collabChannels`) state `channels`로 보낸다(`channel`은 페이지 제목 "A and B"와 첫 채널의 아바타·탭, 옛 앱용). 앱은 YouTube처럼 아바타를 겹친 알약 하나에 "A and B"를 그대로 보여 주고, 탭하면 채널 고르기 시트 → 그 채널의 탭 시트, 고르면 `go_channel {tab, index}`.
- 프레임 탐색 다이얼(capability `frame_step`, 모든 사이트, 라이브·사진 제외): 재생 블록 윗줄 가운데(`frame_dial.dart`). 윗줄 왼쪽은 라이브 채팅 버튼(없으면 빈칸), 오른쪽은 Theater·Full screen. 숏폼은 Full screen 버튼이 없다(세로 영상이라 효과 없음). 다이얼은 양쪽 버튼 바로 앞까지 넓게(빈 왼쪽 칸은 무시), 무료 프레임 버튼 폭은 예전 계산 그대로. Pro이고 일시정지 중일 때만 동작(재생 중·광고는 흐리게, 터치 무반응). 눈금은 5칸이 한 묶음(긴 막대 + 짧은 막대 4개). 영상의 끝(앞쪽 끝도 같게)에서는 다이얼이 튕기는 중이어도 탁 멈추고 강한 햅틱(`heavyImpact`)이 나온다(`PlaybackController.framesLeft`, 1/30초 단위로 남은 프레임을 센다). 무료는 다이얼 대신 같은 자리에 이전/다음 프레임 버튼 두 개(`frame_buttons.dart`, 일부러 한 단계 낮은 경험: 모으기·꾹 누르기 반복·프레임 제한 없음). 영상 끝(앞쪽 끝도 같게)에서 더 탭하면 보내지 않고 에러 햅틱(`HapticType.error`)만 낸다. 그 밖에는 탭할 때마다 바로 `frame_step {frames: ±1}`에 `noAck: true`를 붙여 보낸다(확장은 ack를 보내지 않고, 앱은 기다리지 않아 탭당 메시지 2개, "Browser not responding" 알림도 없음). 다이얼 눈금 한 칸(8px) = 1프레임, 오른쪽으로 밀면 이전 프레임, 칸마다 `selectionClick` 햅틱. 세게 튕기면 그 속도로 더 돌다가 마찰로 멈추고(속도 상한 4000px/s), 멈출 때는 가장 가까운 눈금이 가운데 선에 맞게 붙는다(프레임 이동은 눈금이 가운데를 지날 때). 다이얼은 시간 표시를 바로 옮기고(1/30초 기준) 프레임 수를 모아 약 0.1초마다 `frame_step {frames}` 하나로 보낸다. 확장은 재생 중 `requestVideoFrameCallback`으로 프레임 길이를 재서(흔한 fps로 맞춤, 재기 전엔 30fps) `currentTime`을 옮긴다(Netflix는 플레이어 seek). YouTube `,` `.` 단축키는 쓰지 않는다.
- 재생 위치는 Ably `playback` 메시지(`playbackSnapshotProvider`, `playback_controller.dart`)를 받은 로컬 시각 기준으로 `PlaybackController`가 보간한다(확장의 `updatedAt`을 쓰지 않아 시계 오차와 무관). seek·속도·볼륨은 앱이 먼저 바꾸고 맞는 값이 오거나 2초가 지날 때까지 들어오는 값을 무시한다. 규칙은 `playback_math.dart`(단위 테스트 있음).
- Pro 여부는 `proControllerProvider`: RevenueCat entitlement `zappit_pro`. customer info 리스너로 구매·복원·만료·계정 전환이 바로 반영된다. 디버그 빌드에서는 Pro 화면의 스위치로 강제로 켤 수 있다.
- 기능 제한은 `proAccessProvider`(`features/purchase/pro_preview.dart`)로 판단한다: 구독(`proControllerProvider`) 또는 Pro preview 중. Pro 화면·More 배너처럼 구독 여부 자체가 필요한 곳만 `proControllerProvider`를 쓴다.
- 무료/Pro 구분: 무료는 일반 영상 플레이어 수준(기본 컨트롤러), 사이트 전용 기능(전용 컨트롤러)은 Pro.
  - 블록은 `targetProvider`가 준 capability로 판단하는데, 이 provider는 무료일 때 `proCapabilities`(chat, captions, chapters, episodes, next_episode, skip_ad, skip_intro, prev_next, home, quality, browse_menu, playlist, categories)를 뺀 target이다(`target_controller.dart`). 확장이 보낸 원래 값은 `browserTargetProvider`. 무료 숏폼은 이전/다음 레일 대신 replay·loop 버튼이 보인다.
  - 화면 모드(`remote_mode.dart`): YouTube·Netflix의 영상 페이지가 아니면 Nothing Playing. 단 둘러보기 페이지(홈·채널·피드, Netflix `/browse`)는 Pro면 홈 D-pad. YouTube 영상 종료 후 다음 영상 고르는 D-pad(pick)도 Pro: 무료는 Nothing Playing(Up next의 Play now·Cancel은 무료도 남음). Pro의 pick 화면에는 D-pad 위에 Home(YouTube 홈)·Watch again(끝난 영상 처음부터) 버튼. 영상이 아예 없는 탭은 제목 "No video found". 둘러보기·종료 화면의 Nothing Playing은 제목 "Nothing playing"(영상이 없는 탭의 "No video found"와 구분)과 할 일 안내 문구(Pick a tab·Paste a link 버튼 없음, Pro 업셀 버튼도 없음).
  - 속도·Voice Boost·반복 제한은 그대로.
  - Pro 시트(자막, 챕터, 에피소드, 재생목록, Categories, YouTube 메뉴 시트)는 `showProSheet`(`pro_sheet.dart`)로 연다. Pro가 끝나면 스스로 닫고 상단 알림("Your Pro preview has ended" 등). 맛보기 종료면 종료 팝업이 대신 알린다(알림 생략). 브라우저에 이미 켠 Pro 상태(배속, 구간 반복, 자막)는 되돌리지 않는다.
  - 앱 presence 데이터에 `pro`(구독 또는 맛보기)를 싣는다(`BrowserPresence.setPro`, `main.dart`에서 연결). 확장은 `zappitRemotePro`로 content script에 전하고, 무료면 YouTube·Netflix 홈과 YouTube 종료 화면의 카드 자동 포커스를 하지 않는다(`AdapterContext.homeRemote`). `pro`가 없는 옛 앱은 Pro로 본다.
  - Netflix 프로필 선택 화면은 state `profilePicker`: 앱 D-pad 버튼이 "Select", Categories 숨김.
- Pro preview(리버스 트라이얼): 앱과 확장이 처음 연결되면(`ConnectionPhase.connected`) 7일 동안 결제 없이 모든 Pro 기능을 연다. 맛보기는 계정이 아니라 폰의 것이다(구독과 같음): 다른 브라우저로 옮기거나 Reset해도 그대로, 같은 브라우저에 연결된 폰끼리도 각자. 시작은 Cloud Function `pro_preview_start`(App Check 필수)가 한다: `proPreviewClaims/{phoneId}.startedAt`(폰 표식(iOS Keychain 임의 값, Android ANDROID_ID) 해시, 서버 시각, 클라이언트는 한 문서씩 읽기만)을 기록하고, 앱은 그 문서를 듣는다. 맛보기는 폰당 한 번: 그 기록, 그리고 iOS DeviceCheck bit0 / Android Play Integrity device recall bitFirst(재설치·초기화로 안 지워짐). 기록이 있으면 그 시작 시각, OS 비트만 걸리면 이미 끝난 맛보기가 된다. 예전 계정 필드 `users/{uid}.proPreviewStartedAt`은 더 쓰지 않는다. 거절(4xx)하면 사유를 `pro_preview_start refused` 경고 로그로 남긴다. OS가 표식을 주지 않는 폰(드문 비정상 Android 등)은 앱이 만든 임의 값(SharedPreferences, 재설치하면 바뀜)으로 연결은 되지만 `markerFallback`으로 알려 맛보기는 처음부터 끝난 상태다(종료 팝업도 띄우지 않음). 앱은 `PhoneIdentity`(`features/pairing/phone_identity.dart`, 네이티브 채널 `tv.zappit/device`)로 표식·토큰을 보낸다. 끝나는 시각은 RTDB `.info/serverTimeOffset`으로 보정한 서버 시각 기준. 처음 시작할 때만 "You're connected!" 다이얼로그. 구독 중이면 시작하지 않는다. 맛보기 중에도 구매는 막지 않고 Pro 화면에 종료 시각을 보여준다. 넛지(이 폰에서 한 번. 계정별이 아님: Reset 후 QR로 다시 연결하면 새 계정이 끝난 맛보기를 물려받아 매번 떴다. 연결 중·미구독일 때): 마지막 24시간에 상단 알림 "Pro preview ends tomorrow"(탭하면 Pro 화면), 끝나면(연결 여부와 무관) 팝업 "Your Pro preview has ended"(버튼으로만 닫힘, Learn More → Pro 화면, Close). 앱이 꺼져 있었으면 다음에 앱을 열 때(로딩·QR 화면이 지난 뒤). RevenueCat을 한 번 새로 읽어 구독자에게는 띄우지 않는다. 열려 있던 Pro 시트는 닫히고 별도 알림은 없다.
- 결제는 `features/purchase/purchase_service.dart`. 구독은 Zappit 계정이 아니라 그 폰의 스토어 계정(Apple ID·Google 계정)의 것: `logIn`을 부르지 않아 설치마다 RevenueCat 익명 App User ID이고, 같은 스토어 계정의 설치들은 영수증을 동기화할 때 한 고객으로 묶인다(익명 주인은 Transfer가 아니라 alias. 대시보드 Transfer behavior는 기본값 Transfer to new App User ID). 그래서 같은 브라우저에 연결된 아이폰(구독)·안드로이드(무료)는 각자 다르게 보이고, QR 합류·Reset과 무관하다. 시작할 때 Pro가 아니면 `syncPurchases`(로그인 창 없음)로 다른 기기에서 산 구독을 붙인다. 예전에 uid로 `logIn`한 설치는 시작할 때 한 번 `logOut`하고 sync로 영수증을 옮겨 온다. Firebase uid·폰 ID는 대시보드 검색용 고객 속성(`firebase_uid`, `phone_id`)일 뿐. `restorePurchases`는 사용자가 누르는 Restore 버튼에만. Pro 화면은 디자인 시안대로 직접 만든 화면이고 현재 offering의 연간 패키지(`yearly`)를 판다. Pro 사용자의 구독 관리는 RevenueCat Customer Center.
- 화면 크기 대응: 폰은 세로만, 태블릿은 세로·가로, 폴더블 안쪽 화면, iPad Split View를 지원한다(폰 가로만 미지원). 방향은 `OrientationPolicy`(`core/layout/orientation_policy.dart`)가 물리 화면으로 정한다: 짧은 변 600 미만이면 세로 고정, 아니면 자유(접고 펼 때 다시 판단). iOS는 네이티브 `ZappitViewController`(`ios/Runner/SceneDelegate.swift`)가 정한다: 힌지가 접혀 있거나 작은 화면이면 세로, 아니면 자유. iOS에서 `SystemChrome.setPreferredOrientations`를 부르지 않는다(Flutter가 같이 보내는 `requestGeometryUpdate`가 펼친 뒤까지 남아 iPhone Duo 안쪽 화면이 옆으로 눕는다). Info.plist는 iPhone·iPad 모두 네 방향, `UIRequiresFullScreen` 없음(Split View). 레이아웃은 기기가 아니라 창 크기로 고른다(`context.isFold`·`isTablet`, `core/layout/fold_layout.dart`): 폭 840 이상이고 가로가 더 길면 2단(fold) 레이아웃, 아니면 짧은 변 600 초과면 태블릿 한 줄(최대 600), 그 밖은 폰. fold에서는 `isTablet`이 false(패널 안은 폰 크기 컴포넌트). 2단은 디자인 F-*(`docs/design/zappit-fold.css`, HANDOFF): 힌지에서 나눠 왼쪽 = 정보·목록, 오른쪽 = 조작, 힌지 위에는 아무것도 두지 않음(연결 안 됨 카드만 화면 가운데). 힌지는 Android가 주는 `MediaQuery.displayFeatures`의 세로 hinge/fold를 피하고, 없으면(iOS는 주지 않음) 화면 가운데. `FoldSplit`이 두 패널을 놓고, 탭 셸 안의 화면은 `FoldOrigin`(레일 폭)으로 화면 좌표를 맞춘다. 하단 탭 대신 왼쪽 레일(80). 리모컨: 왼쪽에 설정 버튼·채널 캡슐(맨 위 가운데)·제목(20pt, Netflix 17pt)·챕터/에피소드 큰 목록(목록 없으면 제목을 채널 아래 남은 공간의 세로 가운데), 오른쪽에 사이트·연결 상태·사이트 메뉴(YouTube 내비게이션 바, Home/Back, Netflix 홈 버튼), 아래에 블록. Up next·다음 영상 고르기·D-pad·Nothing playing 안내는 오른쪽. Netflix 홈 D-pad는 Categories 버튼 대신 카테고리 목록(`CategoriesView(inSheet: false)`, 시트와 같은 위젯·동작, 표시 조건 `categoriesShown`)을 왼쪽에 펼친다. Nothing playing·Tabs의 Favorites는 사이트 띠 대신 왼쪽 맨 위 목록(`FavoriteSitesList`: 카드 없이 구분선만, 행 68, 항상 스크롤). QR 화면 모달의 X는 오른쪽 칸 맨 위 끝(화면 모서리는 상태 바·제스처 영역). 시트(`ZpSheet.show`)·상단 알림(`AppNotice`)·링크 패널은 오른쪽 패널 안에 뜬다(채널 캡슐의 시트만 `leftPane: true`로 왼쪽 패널). Tabs는 왼쪽 즐겨찾기·오른쪽 창 목록, More는 왼쪽 목록·오른쪽 상세(Supported sites, Guide·FAQ 웹뷰, 선택 행 테두리. 처음에는 아무것도 고르지 않아 오른쪽이 비어 있다), 리모컨 설정은 왼쪽 일반·오른쪽 사이트 설정, Pro는 왼쪽 목록·오른쪽 혜택 상세(처음부터 첫 번째 혜택이 선택돼 있다), 온보딩·QR 화면은 왼쪽 문구·오른쪽 그림/카메라·버튼. 상태는 provider·위젯 state에 있어 접고 펴도 유지된다. `foldable` 패키지는 쓰지 않는다(iOS 27.1 SDK 전용 네이티브 의존, 힌지 각도가 필요 없음).
- 다크 테마만 지원한다. 다국어는 영어 포함 22개 언어(웹과 같은 목록: ar cs de es fr hi hu id it ja ko pl pt(브라질) ro ru th tr uk vi zh_Hans zh_Hant).
- 상태 관리는 Riverpod 3 + `riverpod_generator`. 전역 접근이 필요한 것(`S` 로컬라이제이션, `Logger`)만 GetIt(`core/services/service_locator.dart`의 `getIt`)에 등록한다. 컨텍스트 없이 문자열이 필요하면 `getIt<S>()`. Riverpod 3에는 StreamProvider의 `.stream`이 없으므로, 모든 이벤트가 필요하면 `ChannelEventBus`처럼 스트림을 객체로 감싸 제공한다.
- import는 barrel 파일을 쓴다: `core/barrel_files/riverpod_core.dart`, `ui_core.dart`, `localization.dart`, `logging.dart`.
- 시작 흐름: `main.dart`에서 Firebase 초기화 → `registerSingletons()` → `SharedPreferences` override → `initializerProvider`(Remote Config + Ably 초기화) 동안 `LoadingPage` → `_AppServices`(공유 링크 수신, PostHog identify, Voice Control 시작/중지).
- 라우팅: `core/routes/router_provider.dart`. 경로 이름은 `app_routes.dart`. 이 폰이 연결됐는지(`phonePairedProvider`)에 따라 `/pair`(QR 화면) ↔ `/remote`로 redirect. 하단 탭은 `StatefulShellRoute.indexedStack`, Pro·리모컨 설정·연결 방법·웹뷰는 root navigator 위의 화면.
- 인증·연결: 로그인 화면 없음. 계정은 브라우저(확장) 하나와 그 폰들(최대 5대)이다. 앱과 확장은 각자 Firebase 익명 계정으로 시작하고(`AuthState.ensureSignedIn`), 확장 팝업의 QR(`https://zappit.tv/p/<코드>`, 5분·1회용)을 앱이 찍으면(`features/pairing`, 기본 카메라로 찍으면 Universal Link/App Link) 폰이 항상 그 브라우저의 계정으로 합류한다(`pair_claim`이 custom token을 줌, 브라우저는 계정을 옮기지 않음). 폰은 한 번에 브라우저 하나에만 연결된다: 이미 다른 브라우저에 연결된 폰이 찍으면 `pair_claim`이 `switch_browser`로 거절하고, 앱이 "Connecting to a new browser will disconnect this phone from its current browser."(`switchBrowserMessage`, Connect/Cancel)를 물은 뒤 `confirm: true`로 다시 부른다. 그러면 서버가 옛 계정의 폰 항목을 지우고(그 브라우저와 다른 폰들은 그대로) 앱은 옮기기 전에 옛 계정의 appOnline 항목을 지운다. 연결된 폰은 `users/{uid}/phones/{phoneId}`(서버가 만듦, 주인은 삭제와 `name` 변경만 가능). 폰이 5대면 `phone_limit`. 폰 이름은 처음 실행 때 기기 모델명(`device_info_plus`)을 SharedPreferences `phoneName`에 저장하고, More > Phone name에서 바꾸면 그 값과 연결 중인 폰 항목의 `name`을 함께 고친다(확장 팝업 폰 목록에 보임). QR 연결 때도 이 이름을 보낸다. 연결된 폰이 브라우저를 바꿀 때는 More → Connect a new browser(`/scan`)로 같은 QR 화면(`PairPage(modal: true)`)을 모달로 연다(다른 점은 닫는 방법뿐: X, 연결되면 스스로 닫힘). QR로 연결하면 `pair_claim`이 브라우저의 `instanceId`를 돌려주고 앱이 그 브라우저가 presence에 보이는 순간(2분 안) `selectedInstanceId`에 쓴다(`PairingService.selectPendingBrowser`). 앱은 자기 항목을 계속 듣다가 지워지면(확장 Reset) 새 익명 계정으로 가서 QR 화면을 띄운다(알림 없음). 끊기: 폰은 More → Disconnect this phone(자기 항목만 지우고 새 익명 계정으로), 확장은 팝업 Settings → Reset(경고 팝업 후 그 브라우저의 폰을 모두 지우고 브라우저도 새 익명 계정으로. 폰 분실 대비). 맛보기·구독·설정은 폰의 것이라 연결을 바꿔도 그대로. 현재 규칙과 예상 문제: `docs/연결규칙.pdf`(원본 HTML `../zappit_assets/docs/connection-rules/connection-rules.html`. 고칠 때는 HTML을 고치고 Chrome `--headless=new --no-pdf-header-footer --print-to-pdf`로 다시 만든다).
- App Check: `pair_claim`·`pro_preview_start`에 강제. 디버그 빌드는 debug provider(콘솔 App Check에 debug token 등록 필요).
- 상수: `core/constants/config.dart`(OAuth 클라이언트 ID, Functions region, 웹 URL, 공유 URL, App Store ID, PostHog).
- Firebase 네이티브 설정(`ios/Runner/GoogleService-Info.plist`의 `DATABASE_URL`, `android/app/google-services.json`의 `firebase_url`)은 `lib/firebase_options.dart`와 값이 같아야 한다. 다르면 시작할 때 `[core/duplicate-app]`으로 실패한다.


## 지원 사이트 추가 규칙

- 지원 사이트는 앱과 확장에 고정 목록으로 넣고 함께 배포한다(서버 목록 없음).
- 새 지원 사이트를 추가할 때마다 Favorites 기본 포함 여부를 사용자에게 묻고 그대로 반영한다.
- 기본 포함으로 정해지면 기본 즐겨찾기 목록(`UserSettings.defaultFavorites`)에만 넣는다. 즐겨찾기를 이미 저장한 사용자(폰 설정에 `favoriteSites`가 있는 사용자)의 목록은 건드리지 않는다. 즉 신규 사용자(아직 즐겨찾기를 저장하지 않은 사용자)에게만 반영된다.


## 앱 ↔ 확장 실시간 통신 (Ably)

- 앱과 확장은 QR 연결로 같은 (익명) Firebase 계정이 되고, 같은 Ably 채널 `zappit:<Firebase UID>`를 쓴다.
- 인증은 Ably 토큰: 앱(`RealtimeService`)과 확장(`ably-link.ts`)이 `authCallback`에서 Cloud Function `ably_token`을 부른다. 토큰은 본인 채널 `zappit:{uid}`에만 publish·subscribe·presence 권한, 24시간. 클라이언트에 Ably 키를 두지 않는다(키는 Secret Manager `ABLY_API_KEY`). 앱은 로그인 시 연결, 계정 전환 시 `authorize()`, 로그아웃 시 close. 이름 규칙은 앱 `core/realtime/channel_provider.dart`의 `RealtimeChannelNames`와 확장 `src/lib/ably-channel.ts`의 `getAblyChannelName`에 각각 있다. 바꾸려면 두 곳을 같이 바꾼다.
- Ably clientId는 앱과 확장 모두 계정 uid다(토큰이 넣어 줌). Ably가 MAU(월 활성 clientId)로 과금하므로 한 사람은 기기 수와 무관하게 MAU 1개다. 기기 구분은 clientId가 아니라 presence data(`device`, `instanceId`)와 메시지의 `targetInstanceId`·`instanceId`로 한다. SDK는 기기용 패키지(앱 `ably_pubsub_device_flutter` 2.x, 확장 `@ably/pubsub-device` 3.x, `createClient()`)만 MAU 계정에서 받아 준다. Ably 계정은 2026-12-02부터 MAU 요금(Free)이고, `ably_token`은 uid 외의 clientId를 거부한다. 앱은 이 폰이 연결(`phonePairedProvider`)된 계정에서만 Ably에 연결한다(`RealtimeService.setPaired`, `PairingWatcher`가 알려 줌): 연결 전 QR 화면의 익명 계정이 MAU로 세지지 않게. 확장은 원래 앱이 있을 때만 연결한다(on-demand). 분석: `docs/Ably MAU 요금제 분석.md`.
- 앱 presence data `{device: 'flutter', type: 'remote', pro, sites}`. `sites`는 이 앱 버전이 전용 리모컨을 아는 사이트(`Site.supported`). 확장은 연결된 앱(여럿이면 모두)이 모르는 사이트를 일반 사이트로 다룬다(`forApp`: target·capability·어댑터 모두 generic, 카드 포커스 같은 사이트 동작 없음). 그래서 확장이 먼저 새 사이트를 지원해도 앱이 업데이트될 때까지는 일반 리모컨만 보인다. `sites`가 없는 앱은 처음 5개를 아는 것으로 본다. 확장은 목록을 `zappitAppSites`(chrome.storage)로 content script에 전하고, 바뀌면 열린 탭의 어댑터를 바꾼다. 확장 presence data에 `instanceId`·브라우저·OS·기기 이름·대상 탭 제목.
- 선택된 브라우저(`session/{uid}/selectedInstanceId`)만 'target'·'state'·'ack'를 보내고 RTDB에 쓴다. 온라인 브라우저가 하나뿐이고 선택이 비었으면 앱과 확장이 같은 RTDB transaction 규칙으로 그 브라우저를 선택한다.
- 앱은 포그라운드 동안 RTDB `session/{uid}/appOnline/{push key}`에 `{at, phoneId}`를 쓴다(연결마다 한 항목, `onDisconnect`로 지움). 확장은 이 노드를 항상 듣고, 앱이 있을 때만 Ably를 연다. 팝업 폰 목록의 "Connected"(초록 점)는 그 폰의 `phoneId`가 여기 있고 상단이 "Remote connected"(앱 presence 있음 + 이 브라우저가 선택됨)일 때다. 폰이 연결을 끊을 때는 자기 `phoneId` 항목만 지운다(`BrowserPresence.clearAppOnline`).
- 확장 background ↔ popup 간 상태는 `chrome.storage` 키 `zappitAblyStatus`(`PopupStatus`)로 동기화한다.
- 영상 상태(재생 위치, 볼륨 등)는 Ably `playback` 메시지로 확장 → 앱 단방향 전달한다(재생 중 최대 초당 1번, 재생·일시정지·seek 등은 즉시. 2026-12 전에는 Ably 메시지를 아끼려고 RTDB `playback/{uid}`였는데 MAU 요금에서는 이유가 없어 옮겼다). Ably는 마지막 값을 남기지 않으므로 앱이 presence에 들어오거나 ping하면 확장이 다시 보낸다(`PlaybackWriter.forget`). RTDB(us-central1, `https://zappit-23ad8-default-rtdb.firebaseio.com`)에는 `session/{uid}`(선택된 브라우저, appOnline)와 `pairings`가 남는다.


## 확장 구조 (`../zappit_extension/src/`)

- `entrypoints/background.ts`: 인증 상태에 따라 `lib/background/controller.ts`(`Controller`)를 시작/중지하고 알람·메시지를 연결한다.
- `lib/background/`: `ably-link.ts`(Ably, presence, command 구독), `session.ts`(선택된 브라우저, 자동 선택), `target-tracker.ts`(마지막 포커스된 일반 창의 활성 탭, 프레임별 미디어 보고), `playback-writer.ts`(Ably `playback` 메시지, 1초 throttle), `tabs-sync.ts`(Firestore Lite로 탭 목록), `activity.ts`(60일 동안 앱 연결이 없으면 로그아웃 없이 RTDB만 끊고 쉼, 팝업을 열면 다시 연결), `pairing.ts`(QR 코드, RTDB `pairings/{code}/result`를 듣다가 custom token으로 전환), `phones.ts`(연결된 폰 목록, Reset 때 전부 삭제), `sounds.ts`(사운드: Chrome·Edge는 offscreen, Safari는 컨테이너 앱의 `SafariWebExtensionHandler.swift`가 `sendNativeMessage`로 받아 재생. Safari background page의 `Audio`는 사용자 동작이 없어 소리가 나지 않는다. 파일은 `public/sounds/`).
- `entrypoints/content/index.ts`: 모든 페이지·모든 프레임. 사이트 어댑터(`lib/content/adapters/`: generic, youtube, netflix, shortform)와 `MediaController`(제어할 video 선택: 장식용 후순위, 보이는 것, 재생 중, 크기 순. Loop·A-B·속도 맛보기)를 연결한다. 사이트 UI 상태는 최상위 프레임만 보낸다.
- `entrypoints/main-world.content.ts`: YouTube·Netflix 페이지 컨텍스트(manifest `world: 'MAIN'` content script)에서 플레이어 API를 부른다(자막, 볼륨, Netflix seek·메타데이터). `lib/content/bridge.ts`가 `document`의 CustomEvent로 요청한다. `<script>` 태그로 넣지 않는다(Safari는 페이지 CSP를 적용해 YouTube에서 막힌다).
- 확장 업데이트 전부터 열려 있던 탭: background가 content script를 다시 넣는다(`requestReportsOrInject`, 응답이 `{ok: true}`일 때만 살아 있다고 본다. Safari는 받는 쪽이 없어도 `tabs.sendMessage`가 오류 없이 끝난다). MAIN world 스크립트는 다시 넣을 수 없어서, content script가 MAIN world 버전(`__ZAPPIT_MAIN_WORLD__`, `main-world.content.ts` 소스 해시)으로 확인하고 다르면 `state.needsReload`를 보낸다. 그 파일을 바꾸지 않은 업데이트는 새로고침이 필요 없다. Safari는 다시 넣은 스크립트가 확장과 통신하지 못하므로(새로고침만 해결), 다시 넣은 뒤에도 응답이 없으면 background가 직접 `needsReload` 상태를 보낸다. 스크립트를 넣을 수 없는 페이지(`chrome://`, 웹 스토어, 다른 확장 페이지: 넣기가 실패함)는 새로고침해도 소용없으므로 `needsReload` 없이 빈 상태만 보낸다. 확장이 주소를 읽을 수 없는 탭(위 페이지들)은 사이트 `none`("Web" 아님). 리모컨 사용 중(앱 연결, 선택된 브라우저)에 그 탭이 대상이 되면 background가 탭을 스스로 한 번 새로고침한다(YouTube는 재생 위치 유지). 그래도 `needsReload`면 앱이 리모컨 상단에 새로고침 배너를 띄우고 `reload_tab`을 보낸다. Safari에서 새로고침 뒤에도(3초 뒤 다시 확인) 응답이 없으면 `unreachable`도 보내고, 앱은 버튼 없이 "Quit and reopen Safari"를 안내한다: Safari를 켜 둔 채 확장이 교체되면(개발 중 Archive 뒤 Run에서 재현) Safari가 확장 두 벌을 함께 띄워 페이지가 다른 쪽에 붙을 수 있고, Safari를 다시 열어야만 풀린다. 웹페이지가 아닌 탭(Safari 시작 페이지)은 넣기가 실패하지 않으므로 주소로 먼저 거른다.
- `lib/lrud.ts`: BBC lrud-spatial의 이동 판정 이식(Apache-2.0). 다른 점은 파일 머리 주석 참고. `lib/content/focus-navigator.ts`가 가상 포커스로 홈 화면·종료 화면 카드를 이동한다.
- `lib/selectors.ts`: 사이트별 기본 셀렉터와 원격 JSON(`https://zappit-23ad8.web.app/selectors/v1.json`) 병합. 사이트 UI가 바뀌면 원격 JSON만 고쳐 배포한다(1시간마다 갱신). 사이트가 바뀌면 옛 셀렉터를 예비로 남겨 목록이 늘기만 하므로, content script가 어느 셀렉터가 맞았는지(`site|key|selector`) 모아 background가 하루 한 번 `selector_hits`로 보낸다(`lib/background/selector-hits.ts`). 1년쯤마다 `zappit_firebase/functions`에서 `node scripts/unused-selectors.mjs`로 목록은 맞는데 그 셀렉터만 안 맞은(UNUSED) 것을 지운다(목록 전체가 안 맞은 NO DATA는 남김). 명령이 필요한 요소를 못 찾으면 어댑터가 `missing('<셀렉터 이름>')`을 돌려주고, background가 PostHog `extension_selector_missing`(site·셀렉터 이름·명령만, 브라우저별 조합당 하루 1회)으로 보고한다(`lib/background/selector-telemetry.ts`).
- `lib/protocol.ts`: 앱과 같은 메시지 규격(TypeScript). `lib/sites.ts`: URL로 사이트·페이지 판별과 capability 목록.
- 다국어: `chrome.i18n` + `public/_locales/<locale>/messages.json`(앱과 같은 22개 언어. 폴더 이름은 Chrome 로케일: `pt_BR`·`pt_PT`(둘 다 브라질 포르투갈어), `zh_CN`, `zh_TW`). manifest 이름·설명은 `__MSG_extName__`·`__MSG_extDescription__`(132자 이내), 기본 `en`. 팝업은 `t('key')`(`lib/i18n.ts`), 숫자·시간은 `$TIME$` 같은 placeholder. 아랍어는 `dir=rtl`이라 CSS는 `inline-start`·`text-align: start`. 문구를 추가·수정하면 모든 언어 파일에 같이 넣고(`src/lib/i18n.test.ts`가 키·placeholder를 검사), 용어는 앱·웹과 맞춘다(웹 FAQ가 팝업의 Settings·Reset을 인용).


## 지원 브라우저 (확장)

- Chrome, Edge, Safari를 지원한다. Edge는 Chrome과 같은 MV3 패키지(`npm run zip`)를 Edge Add-ons에 올린다. Firefox는 출시 후 추가한다(따라서 구현시 브라우저 추가를 고려해 설계한다.). 앱·웹 문구도 세 브라우저를 같이 적는다("Chrome, Edge, or Safari").
- Safari는 MV2를 사용하고, 나머지 브라우저는 MV3를 사용한다. Safari MV3 service worker는 `new WebSocket()`에서 멈추고, MV2 persistent background page는 Ably·RTDB 연결을 유지한다.
- Safari 빌드는 ASCII만 쓴다(`wxt.config.ts`의 esbuild `charset: 'ascii'`). Safari가 background.js를 Latin-1로 읽어 비ASCII 문자가 깨진다. 정규식 리터럴은 esbuild가 바꾸지 않으므로 소스에서 `\u` 이스케이프로 쓴다.
- MV2 분기: `chrome.scripting`이 없으면 `tabs.executeScript`, `storage.session`이 없으면 메모리.
- Safari에는 `offscreen` API가 없다. 로그인은 모든 브라우저가 익명 계정 + QR이라 `identity`를 쓰지 않는다. 배포는 macOS 컨테이너 앱(Xcode Safari Web Extension)으로 한다.
- Chrome 전용 API(`chrome.offscreen`)를 쓰는 코드는 브라우저별로 분기할 수 있게 둔다.


## 개발 참조
- Notion 의 Dev Strategies를 참고한다.
https://app.notion.com/p/Dev-Strategies-3eb30e346279803992f7fe674ffc93d3?source=copy_link
- 구현 중 중요 결정사항은 사용자에게 물어보고 진행한다.
- 문서의 내용보다 더 나은 방법이 있다고 판단되면 더 나은 방법으로 개발한다.
- Voice control 부분은 일단 함수만 만들어놓고, 추후 구현. Wake word는 "Hey Zappit", 감지 엔진은 Sherpa-ONNX Keyword Spotting(Porcupine 아님), 명령 해석은 Gemini API.
- 현재 익스텐션 구현은 장시간 세션 유지를 하고 있다.


## 디자인 참조

디자인 시안과 디자인 시스템은 `zappit_assets/docs/design/`에 있다. 화면을 만들거나 고칠 때 아래 파일을 본다.

- `docs/design/HANDOFF.md`: 가장 먼저 읽는다. 폴더 구성, 화면 목록과 번호, 구조 규칙, 토큰 요약이 있다.
- `docs/design/screens/NN-이름.png`: 화면별 시안 이미지. 화면 모양은 이 이미지를 보고 확인한다. 구현 후에는 앱 스크린샷을 같은 PNG와 나란히 비교해서 어긋난 곳을 고친다.
- `docs/design/boards/*.dc.html`: 같은 화면의 마크업. 구조, 클래스, 값을 읽는 용도다. 브라우저에서 직접 열면 렌더링되지 않는다.
- `docs/design/zappit-app.css`: 앱 레이아웃 값(`za-*` 클래스). 같은 선택자가 여러 번 나오면 아래쪽(버전 번호가 큰 쪽)이 적용된다.
- `docs/design/zappit-tokens.css`, `docs/design/ds/tokens.json`: 색, 간격, 반경, 크기 토큰과 토큰별 사용 규칙. Flutter 테마 토큰으로 한 번 옮긴 뒤 위젯은 토큰만 참조한다.
- `docs/design/ds/components/bundle.css`, `bundle.js`: DS 컴포넌트(`zp-*`)의 스타일과 정의. 컴포넌트마다 위젯 하나로 만든다.
- `docs/design/canvas.json`: 화면 제목, 크기(폰 390×1000, 태블릿 834×1194), 배치 순서.
- `icon_list.md`: 아이콘 목록. 지정된 아이콘은 이 파일을 따른다.
- 동작 규칙(상태 전이, 명령, 데이터 경로)은 Notion의 UI Strategies와 Dev Strategies가 기준이다. 디자인과 어긋나면 구현 전에 물어본다.
- Notion 의 UI Strategies 등의 문서와 디자인 시안 내용이 다를 경우, 디자인 시안을 우선한다.
- 디자인 시안의 UI Element 크기, 간격 등이 완벽하지 않다. 개발하면서 보기좋게 조정하라.
- 폰트는 시스템 폰트를 사용한다.


## 아이콘

- 앱에서 쓰는 아이콘 목록은 `icon_list.md`를 참고한다. 지정된 아이콘은 그대로 쓰고, 목록에 없는 아이콘은 디자인 시안과 같은 모양으로 쓴다.
- 이미지 아이콘은 `assets/images/...` 경로로 불러온다.


## Sound

- Flutter <-> Extension 상호 연결 및 콘트롤 가능한 상태가 됐을 때 : connected.mp3. 이미 연결된 상태에서 다른 폰이 앱을 열어도(Ably presence에 새 앱 멤버, connection id 기준) 다시 connected.mp3(확장 `controller.ts` `greetNewApps`). RTDB appOnline으로 판단하지 않는다: RTDB가 재연결될 때마다 서버가 옛 연결의 `onDisconnect`로 그 폰 항목을 지우고 앱이 다시 써서, 아무도 앱을 열지 않았는데 연결음이 났다.
- Flutter 앱 종료/백그라운드 진입 등 콘트롤 불가능 상태가 됐을 때 : disconnected.mp3. 여러 폰 중 하나만 나가고 다른 폰이 남아 있으면 소리 없음(마지막 폰이 나갈 때만).
- Spatial Navigation으로 카드 이동시 : move.mp3


## IAP 

- RevenueCat(`purchases_flutter`, `purchases_ui_flutter`). entitlement `zappit_pro`. 상품은 `monthly`(월간 $5.99)와 `yearly`(연간 $29.99). 둘 다 현재 offering(`default`)의 패키지(`$rc_monthly`, `$rc_annual`)다. Play 상품 ID는 `monthly:monthly-autorenew`, `yearly:yearly-autorenew`.
- 무료 체험은 연간에만 있다(1주일). App Store는 `yearly`의 Introductory Offer(Free, 1 week), Play는 `yearly-autorenew`의 오퍼 `free-trial-1w`(`free-trial-1m`은 비활성). 1주일인 이유: 연결하면 먼저 7일 Pro 맛보기(Pro preview)를 주므로, 스토어 체험을 시작하는 사람은 이미 가치를 안다. 체험은 자동 결제로 넘어가는 다리 역할만 한다. 월간에는 체험이 없다. iOS는 상품에 체험 정보가 항상 들어 있으므로 `PurchaseService.trialEligible`(RevenueCat `checkTrialOrIntroductoryPriceEligibility`)이 eligible일 때만 체험 문구·버튼·알림 Soft-Ask를 보여준다(unknown은 체험 없음으로 처리). Android는 Play가 자격 없는 계정에 오퍼를 주지 않는다.
- Pro 화면(`pro_page.dart`)은 연간·월간 중 고르는 카드 두 개다. 연간 카드에 "Just $2.50/mo"(연간 가격 ÷ 12)와 절약률 배지("Save 58%")를 보여준다. 절약률은 그 나라 스토어 가격으로 `1 - 연간 / (월간 × 12)`를 계산해 반올림한 정수다(`pro_pricing.dart`, 테스트 있음). 체험이 적용되면 연간 카드 안 아래쪽에 "Starts with a 7-day free trial, then $29.99/year."(기간은 스토어 설정값)를 보여준다. 결제일 날짜는 보여주지 않는다(맛보기 종료 날짜와 겹쳐 자동 결제로 오해할 수 있어서). 카드 아래 공통 문구는 "Cancel anytime in your store account."뿐. 맛보기 중 배너: "Your free Pro preview is active until Nov 19. Subscribe before it ends to seamlessly keep all Pro features."
- 무료 체험을 시작한 직후 앱이 먼저 자체 다이얼로그(soft ask)로 "종료 전날 알려 드릴까요?"를 묻고, "Remind me"를 누르면 그때 OS 알림 권한을 요청한다. 허용하면 첫 결제 전날 오전 10시에 로컬 알림을 예약한다(`trial_reminder.dart`의 `trialReminderDaysBefore`, `flutter_local_notifications`). 그 시각이 이미 지났으면 묻지 않는다.
- 플랫폼별 공개 SDK 키를 쓴다: iOS `appl_`(`revenueCatAppleApiKey`), Android `goog_`(`revenueCatGoogleApiKey`). Test Store(`test_`) 키는 코드에 없다(출시 빌드에 들어가면 안 됨). 디버그 빌드도 실제 스토어 샌드박스로 시험한다.
- Android `MainActivity`는 `FlutterFragmentActivity`여야 한다(Customer Center·Paywall).
- Android release 서명: `keystore.properties`(저장소 루트)와 `android/app/upload-keystore.p12`(Play 업로드 키). 둘 다 gitignore이며 저장소 밖에 백업한다. 없으면 debug 키로 서명된다.
- 광고가 없으므로 Firebase Analytics가 넣는 `AD_ID`·`ACCESS_ADSERVICES_*` 권한을 매니페스트에서 제거했다(Play Console 광고 ID 선언 = No). 다시 넣지 않는다.


## More tab

- Support의 Guide(`tutorialUrl`, `/guide?embed=1`, 메뉴 이름은 웹 가이드 제목과 같게)·FAQ(`faqUrl`, `/faq?embed=1`)는 오른쪽에서 밀려 들어오는 웹뷰(`AppRoutes.webPage`, 뒤로 버튼). 앱 알림이 FAQ 항목을 열 때는 `faqEntryUrl('<id>')`(앵커 id는 웹 FAQ에 고정: toolbar-icon(온보딩 2단계 도움말 줄), site-access, safari-access, chrome-access, camera, sound-blocked 등)

- 맨 아래 버전 표시 바로 위에 Terms of Service · Privacy Policy 텍스트 링크(`ZpTextLink`, 오른쪽에서 밀려 들어오는 웹뷰). QR 화면에는 없다. Pro 화면의 두 링크는 그대로.

- Contact us : 이메일 클라이언트를 띄운다. sssurf와 동일. 이메일 주소는 Remote Config에서 받아온다. Key = support_email_address

- Tell a friend : 온보딩 1단계 "Send install link"와 같다. `getExtensionUrl`(`https://zappit.tv/get`) 링크만 공유한다(`ShareParams(uri:)`, 미리보기는 그 페이지의 OG 태그). 받은 사람이 폰에서 열면 그 폰의 앱 스토어로, 컴퓨터에서 열면 확장 스토어로 간다.

- Rate Zappit : 아래 코드처럼 리뷰페이지 여는 함수 호출, appStoreId = 6823437118
<code>
	InAppReview.instance.openStoreListing(
	    appStoreId: appStoreId,
	);
</code>


## URLs

Render static site custom domain 세팅 완료
const termsOfServiceUrl = 'https://zappit.tv/terms';
const privacyPolicyUrl = 'https://zappit.tv/privacy';

랜딩·가이드(`/guide`, 옛 `/tutorial`)·FAQ(`/faq`, 옛 `/qna`)·`/get`은 구현했다. 앱 웹뷰는 `?embed=1`을 붙인다(사이트 헤더·푸터 숨김). 아래 나머지는 아직 404. 개발 중 웹 URL이 필요하면 아래 가상 URL을 쓰고, 나중에 웹을 구현할 때 이 경로 그대로 만든다. 새 URL을 만들면 이 목록에 추가한다.
- `https://zappit.tv/get`: 설치 안내(온보딩, 구현됨). 확장(컴퓨터)과 앱(폰)을 카드 두 개로 나눠 보여 준다. Chrome·Edge·Safari(Mac)는 스토어 주소가 있으면 그 스토어로 바로 보내고(`zappit_web/src/lib/stores.ts`. Chrome 웹 스토어 `fognbfejecmjjibokgfmgaelenlbmlpn`, Edge Add-ons `hmlhbigoneccjgdebcebmobjopnodokf`은 등록됨, Mac App Store는 아직 비어 있어 "Coming soon" 표시. 랜딩 Browsers·Phones 줄도 Safari·iOS에 "Coming soon"), Firefox 등은 "지금은 Chrome·Edge·Safari" 안내, 폰은 User-Agent로 iOS(iPhone·iPad)는 App Store(`APP_STORE_URL`, iOS 승인 전까지 비어 있어 "Coming soon"), Android는 Google Play로 바로 보낸다(`location.replace`). 랜딩 히어로의 Get Zappit 버튼은 이 `/get`으로 간다. 판별이 안 되는 폰만 페이지에 남아 "컴퓨터에서 zappit.tv/get을 여세요"와 앱 다운로드 버튼(zappit.tv 메인으로). OneLink는 쓰지 않는다
- `https://zappit.tv/voice-control`: Voice Control 사용법 웹뷰
- `https://zappit.tv/faq?embed=1#<id>`: FAQ 항목을 펼치고 그 위치로 스크롤. `#sound-blocked`는 FAQ 중 "소리가 안 나는 이유"(Chrome 자동 재생 정책) 항목. 앱의 `sound_blocked` 상단 스낵바를 탭하면 웹뷰로 연다
- `https://zappit.tv/p/<코드>`: 확장 QR 연결 링크. 앱이 있으면 앱이 열리고(`.well-known/apple-app-site-association`, `assetlinks.json`), 없으면 Render가 `/get`으로 보낸다(그 폰의 스토어로 이어짐, `zappit_web/render.yaml`)


## Keys

- Gemini API Key: `CLAUDE.local.md`에 있다(git에 올리지 않음).
- PostHog (US 리전, host `https://us.i.posthog.com`) : phc_usorcyR7jf7RQGrgFmHFKmPbSs65kyBs2aEpsKziXdiQ



