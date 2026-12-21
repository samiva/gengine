# gengine

C++17 OpenGL/SDL3 learning engine (inspired by TheCherno's game engine series). One executable target, `graphic-stuff`
(`graphic-stuff/`), plus vendored deps in `deps/` (SDL, SDL_image, glm are git submodules; glew is an untracked
release tree). Resources live in `Res/`; their absolute path is baked in at configure time via `path_config.h.in`.

## Rules

- This is a learning project for computer graphics and engine design. Do not edit, create, rename or delete
  any files unless the user explicitly asks for that specific change. Explain, review and suggest instead.

## Layout

This repo (`gengine/`) sits inside `C:\dev\project-gengine\`, which is **not** a git repo. Build trees live next to it:
`build-gengine/` (Windows, Visual Studio) and `build-linux/` (Linux, Docker volume). `gen-gengine.bat` in the parent
configures the Windows tree. Build outputs go to `gengine/bin/` (gitignored).

## Windows build and run (PowerShell, native)

```
cmake -B build-gengine -S gengine -G "Visual Studio 17 2022" -A x64    # from C:\dev\project-gengine, once
cmake --build C:\dev\project-gengine\build-gengine --config Debug
gengine\bin\Debug\graphic-stuff.exe                                      # run from C:\dev\project-gengine\gengine
```

`gengine/compile_commands.json` is a symlink to the Windows build tree's file.

## Linux build and run (Docker container, from `gengine/.devcontainer`)

```
.\dev.ps1 build    # configure + build in the container (Ninja, build-linux volume)
.\dev.ps1 run      # build, then run; the window appears on the Windows desktop via WSLg, GPU through d3d12
.\dev.ps1 claude   # Claude Code inside the container
.\dev.ps1 shell    # bash
```

Needs Docker Desktop with the WSL2 backend. The container keeps running in the background; from the host use
`docker compose -f gengine/.devcontainer/compose.yaml exec dev <cmd>`. Inside the container the equivalent is:

```
cmake -S gengine -B build-linux -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DOPENGL_opengl_LIBRARY=
cmake --build build-linux
```

`-DOPENGL_opengl_LIBRARY=` works around glew's CMake linking only `libOpenGL` and missing `libGLX` on Linux.

## Notes

- The SDL window class is `WindowsWindow` but it is the only `Window` implementation and is used on every platform.
- Sources are globbed (`CONFIGURE_DEPENDS`), so new `.cpp`/`.h` files are picked up on the next build.
- Both builds compile the same sources. Check changes against both when touching platform-sensitive code
  (paths, `windows.h`, MSVC-only functions); `pch.h` defines `_CRT_SECURE_NO_WARNINGS` on Windows only.
- Don't edit `deps/SDL`, `deps/SDL_image`, `deps/glm` (submodules) or `deps/glew` (vendored).
