# AI prompts

Tool: Claude Code (Claude Opus 5.5) in VS Code.

## Part 1: Prompts used

Every prompt, copied as typed and in order.

### 1

Attached: `Assessment Brief.pdf`

> read this pdf carefully and implement all the requiredment and also bouns topic. and you can also add special feature by tacking permission from me, must explain your implementations.

### 2

> All and everythin is complete?

### 3

> I want to add the docs folder as a .gitignore.
>
> and also Make some effecient AI prompts and add to the Readme.md. and also update the readme.md file as a professional. now it's seems like very basic and unprofessional.

## Part 2: Prompt templates for future work

These were **not** used to build the app. They were written afterwards, with AI help, as
a starting point for the next change. Each one names the files, the rules to keep and
how to check the result.

### Add a feature

```text
Add search to the notices screen.

Behaviour: filter by title and body in the current language as the student types. It
works together with the active chip. Show a friendly empty view when nothing matches.

Rules:
- Put the query in NoticeListView (notice_list_controller.dart). Do not filter in widgets.
- All text goes in en.json and bn.json. Colours and spacing come from app/theme.
- Presentation code must not import the data layer.

Done when: there are tests for English, Bangla and no results, and flutter analyze and
flutter test both pass. Ask me before adding a package.
```

### Review the save logic

```text
Review notice_board.dart and notice_board_controller.dart for race conditions.

Check: two saves at once, "Mark all read" during a single save, a refresh during a save,
and a reload during a save. For each, say whether the final state is right and why.

Report only problems you can show with a failing test. Write that test first. Do not
change the code until I have seen it.
```

### Connect a real server

```text
Replace the mock server with a real one at <BASE_URL>.

Only lib/features/notices/data should change. Keep the NoticeRepository contract as it
is, and keep turning every failure into NoticeException. The server keeps the read flags,
so remove ReadFlagStore. The unread endpoint is our own addition: tell me if the server
does not have it.

List the files you plan to change before you start.
```

### Check accessibility

```text
Check the notices screen for accessibility at 360 px width, in English and Bangla, light
and dark.

Cover: text at 200% size, contrast (4.5:1 for small text), 48 px tap targets, screen
reader labels, and reduced motion. Give me a table with the problem, file and line, and
fix. Do not change anything yet.
```
