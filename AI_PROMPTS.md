# Prompt playbook

Engineered prompts for building an app like Notice 101 step by step, then reviewing and
extending it. Claude wrote them after the app was finished, based on what the work
turned out to need. The prompts actually used are in [AI_USAGE_LOG.md](AI_USAGE_LOG.md).

| Build | Check | Extend |
|---|---|---|
| [1. Project rules](#1-project-rules) | [7. Tests](#7-tests) | [11. Add a feature](#11-add-a-feature) |
| [2. Read the brief](#2-read-the-brief) | [8. Race condition review](#8-race-condition-review) | [12. Connect a real server](#12-connect-a-real-server) |
| [3. Domain and contracts](#3-domain-and-contracts) | [9. Accessibility check](#9-accessibility-check) | |
| [4. Mock server](#4-mock-server) | [10. Check on a device](#10-check-on-a-device) | |
| [5. Optimistic saves](#5-optimistic-saves) | | |
| [6. Screen and states](#6-screen-and-states) | | |

## Build

### 1. Project rules

Send this first, or save it as `CLAUDE.md` so it applies to every session.

```text
You are a senior Flutter engineer on Notice 101, a one-screen school notice board.

Stack: latest stable Flutter, Riverpod 3 with codegen, go_router, dio, freezed,
easy_localization (English and Bangla).

Rules:
- Folders: features/<name>/{data,domain,presentation}. Only main.dart and the data layer
  may import the data layer.
- No hard-coded user text. Colours and spacing come from the theme.
- Never show a raw error to the student.
- Ask before adding a package that is not listed above.

How to work:
- If a requirement is unclear, tell me the options and which one you would pick.
- Work in small steps. After each one run flutter analyze and flutter test, and show me
  the result, including failures.
- Do not say something works unless you ran it. Say what you could not check.
```

### 2. Read the brief

Finds contradictions before they turn into code.

```text
Read the attached brief and wireframes. Do not write code yet.

Give me:
1. A checklist of every requirement, marked "must", "bonus" or "deliverable", with its
   page number.
2. Every place where the brief contradicts itself, or where the text, wireframes and
   sample data disagree. For each, suggest a decision and say why.
3. The three requirements most likely to be built wrong, and how you would test them.

Quote the brief for every contradiction. If you find none in a section, say so.
```

### 3. Domain and contracts

```text
Design the domain layer for notices. Plain Dart and freezed only: no Dio, no widgets.

Include:
- Notice, with text in both languages, category, publish time, read flag and an
  optional link
- The server's reply, including server_time
- NoticeRepository as an interface, with one exception type for every failure

Show me the public API first, in under 40 lines, and wait for my approval before you
implement it.
```

### 4. Mock server

```text
Build the mock server as a Dio HttpClientAdapter, so the repository makes normal Dio
calls and cannot tell that the server is fake.

Endpoints:
- GET /notices and GET /notices?filter=unread
- POST /notices/{id}/read and POST /notices/read-all

Behaviour:
- Loads take 5 s and saves 0.5 s. Tests can change both, and the clock.
- Read flags live in memory and in local storage, and survive a restart.
- With no connection, requests fail, also when it drops halfway.
- A debug switch fails the next load or save exactly once. No random errors.

Test every endpoint, the restart, the offline case and the one-time failure.
```

### 5. Optimistic saves

The hardest part of the app, so the prompt describes the failure cases and not only the
goal.

```text
Implement optimistic "mark as read" and "mark all read" with rollback.

The change shows at once. If the save fails, the old state returns and the screen can
offer Retry.

These must all hold:
- A double tap sends one request.
- If A fails and B succeeds, only A rolls back.
- If A is still saving when "mark all read" starts, and then A fails, A ends up read
  once "mark all read" succeeds.
- A refresh during a save does not lose that save.

Compare two designs before you code: restoring a snapshot, and keeping confirmed data
apart from pending saves. Say which cases each one breaks. Then build the better one,
with a test for every case above.
```

### 6. Screen and states

```text
Build the notices screen from the attached wireframes.

States: loading (skeletons), list, notice open in place, no notices, all caught up,
error with Retry, and failed save with a Retry snackbar.

Details that are easy to miss:
- Unread must be clear without colour.
- In the Unread filter, opening a notice marks it read. It must not vanish while the
  student is reading it.
- A failed refresh keeps the current list on screen.
- Riverpod 3 retries failed providers by itself. Retry should be the student's choice.

Support light and dark mode, both languages, a 360 px wide phone and 200% text size.
When done, list every difference from the wireframes and why it is there.
```

## Check

### 7. Tests

```text
Write tests for what the student sees, not for how the code is built.

Use the real mock server with a controlled clock and delays, so the tests cover the
whole path from tap to storage. Do not mock our own classes unless a test needs to
control the order in which saves finish.

Then break the code on purpose in three places: remove the rollback, remove the double
tap guard, and swap two translations. Tell me which tests caught each one, add tests for
any that got through, and restore the code.
```

### 8. Race condition review

```text
Review notice_board.dart and notice_board_controller.dart as someone who did not write
them. Look only for race conditions.

Check: two saves at once, "mark all read" during a single save, a refresh during a save,
and a reload during a save. For each, give the order of events, the final state, and
whether it is right.

Report only problems you can show with a failing test. Write that test first, and do
not change the code until I have seen it. If you find nothing, say so.
```

### 9. Accessibility check

```text
Check the notices screen at 360 px width, in both languages, in light and dark mode.

Cover:
- Text at 200% size
- Contrast, with calculated ratios (4.5:1 for small text)
- Tap targets of at least 48 px
- Screen reader labels, and another way to do every swipe
- Reduced motion

Give me a table: problem, who it affects, file and line, and fix. Put the worst first.
Do not change anything yet.
```

### 10. Check on a device

```text
Run the release build on an emulator and go through every state yourself. Passing tests
are not enough.

Take a screenshot and look at each one: loading, list, open notice, failed save, offline
error, Retry after reconnecting, all caught up, dark mode and Bangla. Use real airplane
mode for the offline states. Restart the app and confirm the read state is still there.

Report in a table: what you did, what you expected, what you saw. Then list what you
could not check.
```

## Extend

### 11. Add a feature

```text
Add search to the notices screen.

Behaviour: filter by title and body in the current language as the student types. It
works together with the active chip. Show a friendly empty view when nothing matches.

Put the query in NoticeListView (notice_list_controller.dart) and do not filter in
widgets. Follow the project rules.

Done when there are tests for English, Bangla and no results, and flutter analyze and
flutter test both pass.
```

### 12. Connect a real server

```text
Replace the mock server with a real one at <BASE_URL>.

Change only lib/features/notices/data. Keep the NoticeRepository contract, and keep
turning every failure into its one exception type. The server keeps the read flags, so
remove ReadFlagStore. POST /notices/{id}/unread is our own addition: tell me if the
server does not have it.

List the files you plan to change, and what could go wrong, before you start.
```

## What makes these work

| Technique | Example |
|---|---|
| Plan before code | 2 and 3 stop for approval |
| Name the failure cases | 5 lists the exact situations that break simple solutions |
| Compare options | 5 asks for two designs before choosing |
| Ask for proof | 8 needs a failing test, and 10 needs screenshots |
| Allow "nothing found" | 2 and 8, so problems are not invented |
| Say when it is done | 11 ends with checks that can be run |
