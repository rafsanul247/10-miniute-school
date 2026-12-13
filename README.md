<h1 align="center">Notice 101</h1>

<p align="center">
  A calm, one-screen school notice board in English and Bangla.<br>
  Changes show instantly, and a failed save rolls back kindly.
</p>

<p align="center">
  <img alt="Flutter 3.47" src="https://img.shields.io/badge/Flutter-3.47-0891B2?logo=flutter&logoColor=white">
  <img alt="Dart 3.13" src="https://img.shields.io/badge/Dart-3.13-0891B2?logo=dart&logoColor=white">
  <img alt="Riverpod 3" src="https://img.shields.io/badge/State-Riverpod_3-0F2530">
  <img alt="28 tests" src="https://img.shields.io/badge/Tests-28-0F2530">
</p>

<p align="center">
  <img src="media/screenshots/02_notices.png" width="24%" alt="List of notices with unread ones highlighted">
  <img src="media/screenshots/03_opened.png" width="24%" alt="A notice opened in place">
  <img src="media/screenshots/04_save_failed.png" width="24%" alt="A failed save rolled back, with Retry">
  <img src="media/screenshots/11_dark_bangla.png" width="24%" alt="Dark mode in Bangla">
</p>

<p align="center"><a href="media/demo.mp4"><b>Watch the 28-second demo</b></a></p>

## Contents

- [Features](#features)
- [Getting started](#getting-started)
- [Screens and states](#screens-and-states)
- [Architecture](#architecture)
- [Key decisions](#key-decisions)
- [Testing](#testing)
- [Scope](#scope)
- [AI usage](#ai-usage)

## Features

**Core**

- Notices open in place and are marked read at once, and the unread badge counts down
- "Mark all read", and rollback with Retry whenever a save fails
- Skeleton, empty and error views, plus pull to refresh
- Read state survives an app restart
- English and Bangla, including Bangla digits and dates
- Light and dark mode

**Bonus**

- Category chips: Exams, Classes and General
- Swipe to mark read or unread, with Undo
- Attachment chip on notices with a link

## Getting started

You need Flutter 3.47 or later (Dart 3.13).

```sh
flutter pub get
flutter run
```

There is no server or API key to set up. Generated code is committed. Run this only after
changing a model, a provider or a translation key:

```sh
dart run build_runner build
dart run easy_localization:generate -S assets/translations -O lib/core/l10n -o locale_keys.g.dart -f keys
```

## Screens and states

| State | How to see it |
|---|---|
| **Loading** | Start the app. Skeletons stay for the whole 5-second load. |
| **Empty** | Comment out the two lines under `EMPTY STATE` in [`mock_notice_adapter.dart`](lib/features/notices/data/mock/mock_notice_adapter.dart), then hot restart. |
| **Error** | Start the app in airplane mode. Turn it off and tap Retry. |
| **Save failed** | Settings icon, **Fail the next save**, then open an unread notice. |
| **All caught up** | Tap **Mark all read**, then the **Unread** chip. |

The settings sheet can also fail the next load. Each switch fails one request and then
turns itself off. To hide them, build with `--dart-define=DEBUG_TOOLS=false`.

<details>
<summary><b>All screenshots</b></summary>

| Loading | Empty | Error | All caught up |
|---|---|---|---|
| ![Loading](media/screenshots/01_loading.png) | ![Empty](media/screenshots/09_empty.png) | ![Error](media/screenshots/10_error.png) | ![All caught up](media/screenshots/08_caught_up.png) |

| Notices | Opened in place | Save failed | Unread filter |
|---|---|---|---|
| ![Notices](media/screenshots/02_notices.png) | ![Opened](media/screenshots/03_opened.png) | ![Save failed](media/screenshots/04_save_failed.png) | ![Unread filter](media/screenshots/05_unread.png) |

| Swipe | Undo | Settings | Dark, Bangla |
|---|---|---|---|
| ![Swipe](media/screenshots/06_swipe.png) | ![Undo](media/screenshots/07_swipe_undo.png) | ![Settings](media/screenshots/12_settings.png) | ![Dark mode in Bangla](media/screenshots/11_dark_bangla.png) |

</details>

## Architecture

Each feature has three layers. Screens and controllers know only the contract in `domain`,
and `main.dart` plugs in the real implementation.

```mermaid
flowchart LR
  subgraph presentation
    S[NoticesScreen] --> C[NoticeBoardController]
  end
  subgraph domain
    R[NoticeRepository contract]
    B[NoticeBoard]
  end
  subgraph data
    I[NoticeRepositoryImpl] --> D[Dio] --> M[MockNoticeAdapter]
    M --> J[(notices.json)]
    M --> P[(Saved read flags)]
  end
  C --> R
  C --> B
  I -. implements .-> R
```

```
lib/
├── main.dart          connects contracts to implementations
├── app/               MaterialApp, router, theme
├── core/              debug fault switch, translation keys
└── features/
    ├── notices/       {data, domain, presentation}
    └── settings/      {data, domain, presentation}
```

| Purpose | Package |
|---|---|
| State and dependency injection | `flutter_riverpod`, `riverpod_annotation` |
| Networking | `dio`, with a mock adapter |
| Models | `freezed`, `json_serializable` |
| Routing | `go_router` |
| Languages | `easy_localization` |
| Local storage | `shared_preferences` |
| Connection check, opening links | `connectivity_plus`, `url_launcher` |

### How a save works

```mermaid
sequenceDiagram
  actor Student
  participant Screen
  participant Controller
  participant API as Mock API
  Student->>Screen: Taps an unread notice
  Screen->>Controller: setRead(id)
  Controller-->>Screen: Shown as read at once
  Controller->>API: POST /notices/{id}/read
  alt Saved
    API-->>Controller: 200
    Controller->>Controller: Confirm the change
  else Failed
    API-->>Controller: Error
    Controller-->>Screen: Unread again
    Screen-->>Student: "Couldn't mark as read" with Retry
  end
```

## Key decisions

| Decision | Why |
|---|---|
| **A rollback drops the pending save.** It does not restore a snapshot. | `NoticeBoard` keeps confirmed data and saves in flight apart. One failed save cannot undo another save or a refresh. |
| **Double taps are stopped twice.** | The controller ignores a notice that is already saving. The card ignores taps while it is moving, so it does not open and close. |
| **An open notice stays in the Unread filter** until it is closed. | Opening marks it read, so it would otherwise vanish while being read. |
| **Unread never relies on colour alone.** | It also has a "New" label, a side bar, a filled icon and a bold title. |
| **The mock is a Dio adapter.** | The repository makes normal Dio calls and does not know the server is fake. |
| **A failed refresh keeps the list.** | The full error view is only for when there is nothing to show. |
| **Riverpod's automatic retry is off.** | The student should see the error and choose when to retry. |
| **`material_ui` replaces `flutter/material.dart`.** | Material now ships as its own package, and go_router already uses it. |

<details>
<summary><b>Where the brief left room</b></summary>

| In the brief | What I did |
|---|---|
| The delay is 5 seconds in two places and about half a second in another | Loads take 5 s and saves 0.5 s. An offline request fails after 0.5 s. |
| `published_at` is only a time, but the wireframe shows "Yesterday" and "Mon" | The mock adds the date: the last time that clock time passed. The extra notices also have `days_ago`. |
| 12 notices are needed and 5 are given | The five are unchanged, and seven are new. |
| There is no call for marking a notice unread | Added `POST /notices/{id}/unread` to the mock for the swipe bonus. |
| `GET /notices?filter=unread` | The mock supports it and it is tested. The app filters on the phone, so chips respond at once. |
| White on the palette cyan has a contrast of 3.7:1 | Small accent text uses a darker cyan (5.4:1). Buttons and chips keep the brand colour, as in the wireframe. |

</details>

## Testing

```sh
flutter analyze
flutter test
```

The 28 tests cover:

- **Mock API:** each call in the brief, saved read flags, offline and one-time faults
- **Save logic:** rollback, double taps, and saves that overlap each other or a refresh
- **Screen:** loading, error, rollback, filters, swipe, Bangla and 200% text size
- **Project rules:** layer imports, and matching keys in both languages

The release build was also checked by hand on an Android 16 emulator (Pixel 7).

## Scope

**Left out on purpose**

- Combining filters, such as unread exams. The wireframe has one active chip.
- An offline cache. It would hide the error state the brief asks for.
- Animations when a notice leaves the Unread filter.

**Known limits**

- The iOS project is included but has not been built, because that needs a Mac.
- The connection check does not notice Wi-Fi without internet.

**With more time**

- Search in both languages
- Offline reading with a "last updated" note, and saves that are sent once back online
- Tests and screenshot comparisons on every push

## AI usage

The app was built with Claude Code. It wrote the code, tests and documentation, and took
the screenshots and recording.

| File | What is in it |
|---|---|
| [AI_USAGE_LOG.md](AI_USAGE_LOG.md) | Every prompt used, word for word and in order |
| [AI_PROMPTS.md](AI_PROMPTS.md) | A playbook of 12 engineered prompts to build, check and extend an app like this one. Claude wrote it after the app was finished. |

A few from the playbook:

- [Read the brief](AI_PROMPTS.md#2-read-the-brief): find contradictions before writing code
- [Optimistic saves](AI_PROMPTS.md#5-optimistic-saves): list the failure cases and compare two designs
- [Race condition review](AI_PROMPTS.md#8-race-condition-review): report only what a failing test can prove
- [Check on a device](AI_PROMPTS.md#10-check-on-a-device): look at every state, not only test results

---

All notices are fictional. Design and starter data are from the Notice 101 brief.
