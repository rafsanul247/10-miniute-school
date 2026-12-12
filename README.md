# Notice 101

A one-screen school notice board in Flutter. Unread notices stand out, tapping one
opens it in place and marks it read at once, and a failed save rolls back with a Retry.

[Screen recording (28 s)](docs/demo.mp4)

| Loading | Notices | Opened in place | Save failed |
|---|---|---|---|
| ![](docs/screenshots/01_loading.png) | ![](docs/screenshots/02_notices.png) | ![](docs/screenshots/03_opened.png) | ![](docs/screenshots/04_save_failed.png) |

| Unread filter | Swipe | Undo | All caught up |
|---|---|---|---|
| ![](docs/screenshots/05_unread.png) | ![](docs/screenshots/06_swipe.png) | ![](docs/screenshots/07_swipe_undo.png) | ![](docs/screenshots/08_caught_up.png) |

| Empty | Error | Dark, Bangla | Settings |
|---|---|---|---|
| ![](docs/screenshots/09_empty.png) | ![](docs/screenshots/10_error.png) | ![](docs/screenshots/11_dark_bangla.png) | ![](docs/screenshots/12_settings.png) |

## Run it

Built with Flutter 3.47.2 and Dart 3.13.2.

```sh
flutter pub get
flutter run
flutter test
```

Generated code is committed. After changing a model, provider or translation key:

```sh
dart run build_runner build
dart run easy_localization:generate -S assets/translations -O lib/core/l10n -o locale_keys.g.dart -f keys
```

## See each state

| State | How |
|---|---|
| Loading | Start the app. Skeletons stay for the 5-second load. |
| Empty | Comment out the two lines under `EMPTY STATE` in `lib/features/notices/data/mock/mock_notice_adapter.dart`, then hot restart. |
| Error | Turn on airplane mode and start the app. Turn it off and tap Retry. Or: settings icon, **Fail the next load**, **Reload the list**. |
| Rollback | Settings icon, **Fail the next save**, then open an unread notice. Airplane mode works too. |
| All caught up | **Mark all read**, then the **Unread** chip. |

Each debug switch fails one request, then turns itself off. Hide them with
`--dart-define=DEBUG_TOOLS=false`.

## Structure

```
lib/
  main.dart                 connects contracts to implementations
  app/                      MaterialApp, router, theme
  core/                     debug fault switch, translation keys
  features/
    notices/
      domain/               Notice, NoticeBoard, filter, repository contract
      data/                 DTOs, Dio repository, mock server, saved read flags
      presentation/         controllers, screen, widgets
    settings/               language, theme, debug switches
```

Screens use the repository contract in `domain`. Only `main.dart` knows the data
layer, and `test/project_rules_test.dart` fails if anything else imports it.

## Key decisions

**Rollback drops a pending save; it does not restore a snapshot.** `NoticeBoard` holds
what the server confirmed plus the saves still in flight, and the screen shows the two
combined. If a save fails, its pending entry is removed and the confirmed value shows
again. With snapshots, one failed save could undo another that succeeded, or a refresh.

**Double taps are stopped twice.** The controller ignores a notice that is already
saving, so only one request goes out. The card ignores taps while it is moving, so a
quick double tap does not open and close it.

**The open notice stays in the Unread filter.** Opening marks it read, so a plain filter
would remove it while the student is reading. It leaves once it is closed.

**Unread does not rely on colour.** It also has a "New" label, a side bar, a filled icon
and a bold title.

**The mock is a Dio adapter.** The repository makes normal Dio calls and does not know
the server is fake. The mock also checks the phone's connection, because a local file
would otherwise load fine in airplane mode.

**Failed refresh keeps the list.** The full error view is only for when there is nothing
to show. A failed pull to refresh shows a snackbar with Retry.

**Riverpod's automatic retry is off.** Riverpod 3 retries failed providers by itself,
which would bypass the Retry button.

**`material_ui` instead of `flutter/material.dart`.** Material now ships as its own
package, and the current go_router already uses it.

### Where the brief left room

| In the brief | What I did |
|---|---|
| The load delay is 5 seconds in two places and "about half a second" in one | Loads take 5 s, saves take 0.5 s. When offline, a load fails after 0.5 s. |
| `published_at` is only a time, but the wireframe shows "Yesterday" and "Mon" | The mock adds the date: the last time that clock time passed. My seven extra notices also have `days_ago`. |
| 12 notices, 5 provided | The five are unchanged. I wrote seven more. |
| Swipe to mark unread has no API call | Added `POST /notices/{id}/unread` to the mock. |
| `GET /notices?filter=unread` | The mock supports it and it is tested. The app filters on the phone, so chips respond at once instead of after 5 s. |
| The palette cyan on white is 3.7:1 | Small accent text uses a darker cyan (5.4:1). Buttons and chips keep the brand colour with white labels, as in the wireframe. |

## Bonus items

All three are done: category chips, swipe to mark read or unread with undo, and an
attachment chip on notices with a link. Screen reader users get the swipe as an action.

## What I cut

- **Combined filters**, such as unread exams. The wireframe has one row with one active chip.
- **Offline cache.** It would hide the error state the brief asks for.
- **List animations** when a notice leaves the Unread filter.

## Known limits

- Run and checked on an Android 16 emulator (Pixel 7). The iOS project is there but has
  not been built, because that needs a Mac.
- The connection check sees Wi-Fi or mobile data being off. It does not notice Wi-Fi
  without internet.

## With more time

- Save the last list for offline reading, with a "last updated" note.
- Queue saves made offline and send them later.
- Combine the unread and category filters.
- Run the tests and a screenshot comparison on every push.

## AI usage log

Built with Claude Code. It wrote the code, tests and this README, and took the
screenshots and recording on an emulator. Every prompt is in
[docs/ai_prompts.md](docs/ai_prompts.md), in order.
