# gengine

I'm trying to improve my C++ and graphics programming skills. This project is inspired by TheCherno's YouTube [Game Engine series](https://www.youtube.com/playlist?list=PLlrATfBNZ98dC-V-N3m0Go4deliWHPFwT)
.

## Linux dev container

The container mounts the parent `project-gengine` folder and keeps the Linux build tree in a Docker volume at
`build-linux/`. It has Claude Code installed and can run the SDL/OpenGL app: the window is shown on the Windows
desktop through WSLg (X11 socket), rendering on the GPU via Mesa's d3d12 driver and `/dev/dxg`.
This needs Docker Desktop with the WSL2 backend. Set `GALLIUM_DRIVER=llvmpipe` to force software rendering.

Without VS Code (from `gengine/.devcontainer`):

```
.\dev.ps1 claude    # start the container if needed and run Claude Code in it (log in once; it persists in a volume)
.\dev.ps1 run       # build, then run graphic-stuff; the window opens on the Windows desktop
.\dev.ps1 shell     # bash
.\dev.ps1 build     # configure + build
.\dev.ps1 down      # stop it
```

The container keeps running in the background, so `docker compose -f gengine/.devcontainer/compose.yaml exec dev <cmd>`
also works from any other tool.

With VS Code: open the `gengine` folder and run **Dev Containers: Reopen in Container**.

```
cmake -S gengine -B build-linux -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DOPENGL_opengl_LIBRARY=
cmake --build build-linux
```

`-DOPENGL_opengl_LIBRARY=` works around glew's CMake linking only `libOpenGL` and missing `libGLX`.
CMake Tools in the container passes it automatically.
