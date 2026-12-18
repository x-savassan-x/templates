# Project Templates

Minimal, "pure bone" starter templates — ready-to-build skeletons with strict compiler/linter hygiene and zero pre-installed sample bloat.

## Available Templates

| Template | Stack | Highlights |
|---|---|---|
| [`cmake/`](./cmake) | C / C++20 | CMake 4.0+, Ninja, `CMakePresets.json` (Clang/GCC), `vcpkg` manifest, `.clangd`, `.clang-format`, `.clang-tidy` |
| [`gradle/`](./gradle) | Java 25 | Gradle 9.9.4 Wrapper (Kotlin DSL), `gradle/libs.versions.toml`, strict `javac -Xlint:all` |
| [`uv/`](./uv) | Python 3.15+ | `uv` (`pyproject.toml`), `[tool.ruff]` (`line-length = 100`), Jupyter `dev` group (`ipykernel`, `ipywidgets`) |

## Usage

Scaffold any template cleanly (without `.git`) using [`degit`](https://github.com/Rich-Harris/degit):

```bash
npx degit x-savassan-x/templates/cmake my-cpp-app
npx degit x-savassan-x/templates/gradle my-java-app
npx degit x-savassan-x/templates/uv my-py-app
```

Then initialize Git and rename the project placeholder (`ProjectName` / `project-name`):

```bash
cd my-java-app
git init -b main
```
