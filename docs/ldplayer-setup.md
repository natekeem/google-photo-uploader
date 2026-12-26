# LDPlayer 9 설치와 설정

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

## 화면 없이 제어할 수 있는 범위

현재 환경에서는 `ld.exe`로 Android에 명령을 보내고 UI Automator로 앱의 버튼과 구조를 읽을 수 있었습니다. Windows 창이 뒤에 있어도 Android 조회 명령은 응답했습니다. 창 최소화 상태에서 앨범 등록과 업로드 완료 확인까지 되는지는 실제 작업 흐름이 정해지면 검증합니다.
