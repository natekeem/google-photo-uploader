# LDPlayer 9 설치와 설정

## 기존 구성의 출처

- 2024년 티스토리 글은 Windows의 LDPlayer 9에서 Magisk, LSPosed, Pixelify GPhotos를 사용한 사례입니다. 설치 화면과 공유 폴더 화면을 원문에서 볼 수 있습니다. [LDPlayer 구성 사례](https://fuerte.tistory.com/163)
- 2024년 뽐뿌 글은 Proxmox의 Android-x86에서 같은 계열의 도구를 사용하고, NAS 공유 폴더를 연결한 사례입니다. [Proxmox 구성 사례](https://m.ppomppu.co.kr/new/bbs_view.php?id=nas&no=44870)

이 PC의 기존 LDPlayer 인스턴스에서 Android 9와 Magisk Delta 계열, LSPosed Manager, Pixelify GPhotos 패키지를 확인했습니다. 구성은 티스토리 사례와 가장 가깝습니다. 설치에 사용한 글과 버전, 각 모듈의 활성 상태는 확인되지 않았습니다.

Google이 공식 안내하는 원본 화질 무제한 대상은 1세대 Pixel입니다. LDPlayer와 Proxmox는 커뮤니티 사례이며, 두 글의 당시 결과로 지금 이 인스턴스에서 새로 올린 파일의 저장용량 처리를 판단할 수는 없습니다. 웹이나 Library API에서 원본 해상도로 올리는 경로는 계정 저장용량을 사용합니다. [Pixel 백업 품질 안내](https://support.google.com/photos/answer/6220791?co=GENIE.Platform%3DAndroid) · [API 업로드 안내](https://developers.google.com/photos/library/guides/upload-media)

## 설치와 인스턴스 준비

1. [LDPlayer 공식 다운로드](https://www.ldplayer.net/)에서 Windows용 LDPlayer 9를 내려받아 설치합니다. 이미 사용하는 인스턴스가 있으면 기존 설치 위치와 인스턴스를 사용합니다.
2. LDMultiPlayer에서 사용할 인스턴스를 시작합니다. 설치 디렉터리의 콘솔에서 인스턴스 목록을 확인합니다. `list2` 출력의 첫 필드가 인스턴스 번호입니다.

~~~powershell
& 'C:\LDPlayer\LDPlayer9\ldconsole.exe' list2
~~~

3. Android의 Play 스토어에서 Google 포토를 설치하거나 기존 앱을 엽니다. 대상 Google 계정은 직접 로그인하고, Google 포토의 백업은 끈 상태로 둡니다. 대상 계정이 기존 인스턴스의 계정 전환 목록에 없으면 사용하기 전에 추가합니다.

[LDPlayer 9 설치 안내](https://www.ldplayer.net/support/ldplayer9-faster-higher-smother-android-emulator.html) · [LDPlayer 콘솔 명령 안내](https://www.ldplayer.net/support/introduction-to-ldplayer-command-line-interface.html)

## 사진 공유 폴더

1. LDPlayer 오른쪽 도구 모음에서 공유 폴더를 엽니다. PC 사진 공유 폴더로 사용할 별도 작업 경로를 지정합니다.
2. Android 공유 폴더를 열어 사진 경로를 확인합니다. 현재 검증한 LDPlayer 9 환경에서는 `/sdcard/Pictures`가 `/mnt/shared/Pictures`를 가리킵니다. PC와 Android가 같은 공유 폴더를 보므로 양쪽에서의 파일 변경이 함께 반영됩니다.
3. 프로젝트의 `.local/settings.json`에 PC 공유 폴더 경로를 기록하고 환경 점검을 실행합니다. 개인 사진 원본 폴더를 공유 폴더로 지정하지 않고 별도 복사본을 사용하는 흐름을 권장합니다.

[LDPlayer 파일 공유 안내](https://www.ldplayer.net/support/how-to-transfer-files-between-pc-and-ldplayer.html)

## 원본 화질과 앨범 등록 확인

Google은 1세대 Pixel의 원본 화질 무제한 혜택을 안내합니다. LDPlayer의 일반 설치나 앱의 저장용량 문구만으로 새 파일에 해당 혜택이 적용되는지 판단할 수 없습니다. 실제 배치 전에 테스트 파일을 올릴 수 있게 되면 대상 계정, 대상 앨범, 원본 화질, 저장용량 반영 여부를 함께 확인합니다. 자동 백업을 끈 상태에서도 Google 포토에서 선택한 항목을 수동 백업하고 앨범으로 관리할 수 있습니다.

[Pixel 백업 품질 안내](https://support.google.com/photos/answer/6220791?co=GENIE.Platform%3DAndroid) · [Android 수동 백업 안내](https://support.google.com/photos/answer/6193313?co=GENIE.Platform%3DAndroid) · [앨범 안내](https://support.google.com/photos/answer/6128849?co=GENIE.Platform%3DAndroid)

## 화면별 확인 순서

| 단계 | 확인할 화면과 항목 |
| --- | --- |
| 공유 폴더 | LDPlayer 도구 모음에서 PC 공유 폴더와 Android 공유 폴더로 각각 들어갑니다. 버튼 위치는 [LDPlayer의 사진 포함 안내](https://www.ldplayer.net/support/how-to-transfer-files-between-pc-and-ldplayer.html)를 참고합니다. |
| 계정 | Google 포토의 프로필 메뉴에서 대상 계정과 자동 백업이 꺼져 있는지 확인합니다. |
| 앨범 | 테스트 업로드가 승인되면 웹의 대상 계정에서 컬렉션 → 앨범을 열어 테스트 파일이 해당 앨범에 나타나는지 확인합니다. |
| 화질·공간 | 테스트 파일의 세부정보에서 원본 화질과 저장용량 표시를 확인합니다. 항목별 저장용량 표시가 없으면 계정 저장용량의 전후 상태를 확인하고, 그 결과로도 판단할 수 없으면 미검증으로 기록합니다. |

화면 증빙을 저장할 때는 계정 주소, 개인 사진, 파일 이름과 PC 경로가 빠진 캡처만 프로젝트에 포함합니다. 현재 가이드는 원문과 공식 도움말의 화면을 참조합니다.

## 화면 없이 제어할 수 있는 범위

현재 환경에서는 `ld.exe`로 Android에 명령을 보내고 UI Automator로 앱의 버튼과 구조를 읽을 수 있었습니다. Windows 창이 뒤에 있어도 Android 조회 명령은 응답했습니다. 창 최소화 상태에서 앨범 등록과 업로드 완료 확인까지 되는지는 실제 작업 흐름이 정해지면 검증합니다.
