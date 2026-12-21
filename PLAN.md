# GEngine: 10-step plan

Where GEngine is now: an SDL3/OpenGL 4.3 app that draws `platform.obj` in flat red. Textures, the lighting
shader, `SurfaceMaterial`, `Light`, framebuffers and the screen-quad shader are partly built. The steps go from
making the foundation solid, to graphics features, to engine design. You'll learn more if you do them in order.

## 1. Commit what you have and clean up
- [ ] Git shows 33 changed files that were never committed. Most of that is line-ending changes from the
      Windows/Linux move, and about 200 lines are real edits. Commit the real work.
- [ ] Add a `.gitattributes` so line endings stop showing up as changes.
- [ ] Remove the stray files (`ShaderProgram.cpp.orig`, the `log.txt`/`stdout.txt`/`error.txt` copies).
- [ ] Check that both the Windows and the Linux build work.

## 2. Fix the main loop and events
- [ ] `WindowsWindow::onUpdate` reads only one SDL event per frame, so events pile up. Read all waiting events
      in a loop.
- [ ] `Application::onWindowResize` ignores the resize, so the viewport and the camera's aspect ratio never
      change. Handle it.
- [ ] `dt` is in milliseconds, so the rotation speed depends on that by accident. Decide on seconds and use
      them everywhere.

## 3. Fix the camera and make it movable
- [ ] `glm::perspective` takes radians, but `Camera3D` passes `45.0f`, which it reads as 45 radians.
- [ ] The camera sits at z=100 looking at an object at z=5.
- [ ] Build a fly camera with WASD and the mouse.
- [ ] Learning goal: view matrices. Work out why `inverse(T*R)` and the commented-out `lookAt` version both
      give a view matrix.

## 4. Add a debug UI (Dear ImGui)
- [ ] Add sliders for the camera, light and material values so every later step is faster to try out and
      understand.
- [ ] This means adding a dependency, so decide how you want to vendor it.

## 5. Get textures working
- [ ] `error.txt` shows that `glTextureStorage2D` received width and height 0, so the image load fails. Look
      at how `"/Textures/..."` becomes a full path.
- [ ] `ImageHandler::LoadImage` reads `img->w`/`h` after `SDL_DestroySurface(img)`.
- [ ] `ImageHandler::LoadImage` `malloc`s a pixel buffer that is never freed.
- [ ] Write a textured shader that uses the platform's base-color texture.

## 6. Make the mesh pipeline complete
- [ ] `ObjLoader` reads positions, normals and texture coordinates, but `FlatColorShader` only uses the
      position. Build a vertex buffer layout with all three attributes.
- [ ] Share duplicate vertices. Note that `Vertex::operator=` is written as if it were `==`, and
      `std::map<Vertex,…>` needs an `operator<`.
- [ ] Load `castle.obj` (5,777 vertices) to test it properly.

## 7. Lighting: finish `SurfaceShader` (Blinn-Phong)
- [ ] Fix the compile errors:
  - it uses `in_position` but declares `in_pos`
  - a comma is missing in `pow(…)`
  - it multiplies a `vec4` by a `vec3`
- [ ] Fix the math. Ambient, diffuse and specular should be added together, not multiplied.
- [ ] The distance falloff uses an already normalized vector, so it's always 1. Fix it.

## 8. Design: rework Material and Light
- [ ] Answer the question in `diagrams/Material.txt`.
- [ ] One design: a Material is a shared shader plus a table of values and textures that it applies when
      bound. Lights and the camera are scene-wide data that the renderer uploads once per frame, for example
      in a uniform buffer.
- [ ] Decide who owns shaders. Right now `Material` holds a raw `ShaderProgram*`, and `TestScene` leaks it
      with `new`. A shader cache or resource manager is one answer.

## 9. Make the renderer smarter
- [ ] Turn `Renderer3D` into a real scene pass. `BeginScene` takes the camera and lights, `Submit` adds draws
      to a queue, and `EndScene` sorts the queue by shader and material, then draws.
- [ ] This is the practical answer to "does frequent shader binding cost a lot?". Measure it before and after.

## 10. Render to a framebuffer, then add shadows
- [ ] Draw the scene into your `Framebuffer`, then show it on screen with `QuadShader`. `TestScene` already
      has `m_fbo` and the quad data for this.
- [ ] Add gamma correction and a simple post effect.
- [ ] To finish, add shadow mapping: render a depth pass from the light into an FBO and sample it in the
      lighting shader.
