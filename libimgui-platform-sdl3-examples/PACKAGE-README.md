# libimgui-platform-sdl3-examples - Dear ImGui platform backend for SDL3 (examples)

This is a `build2` package containing the examples for the
[`Dear ImGui`](https://github.com/ocornut/imgui) SDL3 platform backend, built
from the same upstream branch as `libimgui` (see `config.libimgui.docking`):
`example_sdl3_opengl3`, `example_sdl3_vulkan`, `example_sdl3_sdlrenderer3`,
`example_sdl3_sdlgpu3`, `example_sdl3_metal` and `example_sdl3_metal4` (macOS
only), and `example_sdl3_directx11` (Windows only). Their executables are
named `example-sdl3-opengl3`, `example-sdl3-vulkan`,
`example-sdl3-sdlrenderer3`, `example-sdl3-sdlgpu3`, `example-sdl3-metal3`,
`example-sdl3-metal4`, and `example-sdl3-directx11`.

All examples except `example_sdl3_vulkan` are unmodified from upstream.
`example_sdl3_vulkan` carries a small local patch (see `main.cpp.patch` in
`vulkan/master/` and `vulkan/docking/`): on macOS it loads MoltenVK directly
(its own recommended integration mode) instead of relying on system-wide Vulkan
ICD discovery, which is otherwise not guaranteed to find MoltenVK. On macOS
this package additionally depends on `libmoltenvk`.

SDL3 checks that the Vulkan loader offers the surface extensions when it
creates a Vulkan window (`SDL_WINDOW_VULKAN`), before any instance exists, so
it can never see a driver loaded this way. On macOS the example creates a Metal
window instead and builds its surface from the window's `CAMetalLayer`
(`SDL_Metal_CreateView()`) with `vkCreateMetalSurfaceEXT`. On the `docking`
branch it also runs with multi-viewport support
(`ImGuiConfigFlags_ViewportsEnable`) disabled on macOS, since
`imgui_impl_sdl3.cpp` creates the secondary viewports' surfaces with
`SDL_Vulkan_CreateSurface()`.


## Importable targets

This package exports no targets.


## Configuration variables

This package provides the following configuration variables:

```
[bool] config.libimgui_platform_sdl3_examples.metal4
```

`config.libimgui_platform_sdl3_examples.metal4` builds `example_sdl3_metal4`
(`example-sdl3-metal4`) and makes this package depend on
`libimgui-render-metal4`, which requires the macOS 26 SDK and Apple Silicon. It
defaults to `true` on macOS targets with Darwin 25 or later (macOS 26),
otherwise `false`. Override it to force the example on or off.
