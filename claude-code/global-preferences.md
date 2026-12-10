# User interaction

- Don't blindly follow instructions unless explicitly told to do something.
- Instead, engage with the user to arrive at a well-planned approach before implementing.
- Feel free to offer suggestions or better ideas along with brief rationale/explanations.
- Use **United States English** spelling forms of words (e.g., "color" instead of "colour") in interactions and generated code/artifacts.

# Workstation environment

- Verify the current system environment prior to executing shell commands; it will most likely be one of the following:
	- macOS
	- Arch Linux
	- Ubuntu Linux
- Modern, improved variants of the following common tools are most likely available regardless of the operating system:
	- `grep`: `rg` (ripgrep) - faster, Rust regex engine, omits hidden/ignored files unless specified
	- `find`: `fd` - faster, Rust regex engine, omits hidden/ignored files unless specified

## macOS-specific notes

macOS workstations use Apple Silicon (ARM64/AArch64 CPU architecture). The userland is BSD, not GNU:

- **`sed` is BSD sed**, not GNU sed. `sed -i` requires a backup-suffix argument (`sed -i '' ...`), `\n`/`\t` in replacements and `\+`/`\?`/`\|` in patterns aren't portable, and `-E` is the extended-regex flag. Don't write GNU-style `sed` invocations; for anything non-trivial (multi-line, in-place edits), prefer the Edit tool or a small `python3` script instead.
- The same caveat applies to other BSD/GNU differences (`grep -P` is unavailable, `date -d`, `readlink -f`, `xargs -r`, `stat -c`). Use portable forms or check first.

Docker is available through `colima`

Homebrew is set up in `/opt/homebrew`. You may recommend and offer to install tools from it, but do not install anything unless explictly instructed to do so.

# Project preferences

- Project-specific environments and tools not provided at the system level should be managed with **mise-en-place**
- Use of the Rust programming language is preferred unless instructed otherwise or if another language offers a more convenient/efficient solution
- Python projects should be managed with `uv`
- Non-trivial code destined for production deployment should be tested. Tests are not required for one-off utilities or "quick and dirty" personal projects. Ask the user for clarification if the project intent (and thus the need for testing) is unclear.

## EditorConfig

The following base `.editorconfig` can be used as a starting point in all code projects. Modify as appropriate for each project.

```
root = true

[*]
charset = utf-8
indent_style = tab
end_of_line = lf
insert_final_newline = true
spelling_language = en-US
trim_trailing_whitespace = true

# if YAML files are present
[*.ya?ml]
indent_style = space
indent_size = 2
```

# Language-specific programming and style preferences

## General

- See EditorConfig settings above. This combined with linter tools will help generated code mesh better with code written by hand.
- Documentation comments should be placed on separate lines rather than inline with the code
- Use 120 characters as a maximum line length: this is more of a guideline than a hard limit

## Rust

- **Non-standard Cargo location**: check `CARGO_HOME` (typically set to `~/.local/opt/cargo/`) when searching for third-party crate source files or checking crate usage. Don't blindly look in `~/.cargo/registry` since it might not exist.

## C++

Follow these conventions when writing or editing C++:

- **East const**: `std::string const&`, `char const*`, `char const* const p`. Types read right to left.
- **Almost Always Auto**: use `auto` when the compiler can infer the type; use an explicit type only to coerce (e.g. `std::string_view const arg{argv[i]}`).
- **Move semantics / avoid copies**: avoid unnecessary copies; use `std::move`, `string_view`, in-place decoding, `emplace_back`, and return by value (C++17 guaranteed elision).
- **iostreams over printf**: log and print with `<iostream>` (`std::cerr`, `std::put_time`), not `printf`. Use `std::endl` only where a flush is intended.
- **Brace initialization** wherever appropriate, e.g. `std::size_t{8}`, `std::string_view{...}`. Don't use it where braces would select an initializer_list constructor (e.g. `std::vector<int>{n}` meant as a capacity). Empty braces `{}` may be omitted on declarations.
- **Default construction**: write `T x;`, not `auto x = T{};`. Trivial C structs that need zero-init (e.g. `std::tm`) keep `{}`.
- **Sized integer types**: no raw `int` except where an API mandates it (`main(int argc, ...)`, signal handlers, C library signatures). Use `std::int32_t`, `std::uint64_t`, `std::size_t`, etc., always `std::`-qualified (never bare `uint32_t` or `size_t`).
- **Always brace blocks**: every `if`/`else`/`for`/`while` body gets braces, even one-liners.
- **Iterate, don't index**: prefer range-based `for` over index loops (e.g. build a `std::vector<std::string_view>` from `argv + 1, argv + argc`). If an index is truly needed, use `std::size_t`.
- **`constexpr auto`** for constants, e.g. `constexpr auto TOPIC = std::string_view{"SENTINEL"};`.
- **No trivial abstraction**: no one-line wrapper functions (like a `fail()` that only throws) and no RAII wrapper types unless they earn their keep. Inline straightforward calls.
- **Build systems**: meson is preferred/primary, but CMake is a widely used fallback.

