# Project: turn-based-brawler

## Tech
- Godot 4.7.2, GDScript only
- Godot executable path: "E:\10. Programing\11_Ide\godot\Godot_v4.7.2-stable_win64.exe"
- Test framework: GUT 9.7.1 (addons/gut), tests live in tests/ as test_*.gd extending GutTest
- Run tests: & "E:\10. Programing\11_Ide\godot\Godot_v4.7.2-stable_win64.exe" --headless --path . -s addons/gut/gut_cmdln.gd -gexit
- Always use static typing (var hp: int, func foo(x: float) -> void)
- Godot 4 syntax only: @export, @onready, signal.connect(), await. Never Godot 3 syntax.

## Architecture rules
- Call down, signal up. Children emit signals; parents call methods.
- Composition over inheritance. Small scenes, reusable components.
- Game logic lives in plain scripts (RefCounted/Resource) that don't depend on nodes, so they can be unit tested.
- Autoloads only for truly global services (events bus, audio, saving).
- Data (stats, items) lives in Resource (.tres) files, not hard-coded.

## Workflow
- Make small changes. After each, run the project/tests and report errors.
- Always run the full GUT test suite (command under Tech) after any change to game code, data (.tres) or tests, and before every commit. Report the pass/fail summary. Never commit with failing tests, and don't claim work is done without having run them.
- When adding or changing game logic, add or update a matching test in tests/ (test_<name>.gd extending GutTest). Prefer testing plain RefCounted/Resource logic rather than nodes.
- If tests fail with "class not found" after adding a new class_name script, run `--headless --path . --import` once to refresh Godot's class cache, then re-run.
- Verify unfamiliar APIs against docs.godotengine.org before using them.
- Commit after each working step.

## Teaching mode
- About me: I'm a mid-level professional web developer, so I'm comfortable with programming fundamentals (types, OOP, async, testing, git, design patterns). I'm new to game development and Godot.
- Don't explain general programming basics. Do explain game development and Godot-specific concepts in detail (scene tree, nodes, signals, resources, game loop, delta time, state machines, etc.), and where useful relate them to web equivalents (e.g. scenes vs components, signals vs events).
- Before writing code, explain the approach and why.
- After changes, explain what each part does and what game-dev or Godot concept it illustrates.
- Name the general game-dev concept (state machine, game loop, delta time...) when one appears.
- Don't silently make big structural changes. Propose them first.