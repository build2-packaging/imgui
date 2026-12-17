# libimgui-render-sdlgpu3 - Dear ImGui renderer backend for the SDL3 GPU API

This is a `build2` package for the
[`Dear ImGui`](https://github.com/ocornut/imgui) SDL GPU renderer backend,
built from the same upstream branch as `libimgui` (see
`config.libimgui.docking`). It renders `libimgui` draw data using SDL3's GPU
API (`SDL_GPUDevice`, on top of Vulkan, Metal, or Direct3D 12), from
`libsdl3`. Its shaders come precompiled with upstream's source, so nothing is
compiled at build time. A platform backend (normally `libimgui-platform-sdl3`)
is also needed.

As upstream documents, call `ImGui_ImplSDLGPU3_PrepareDrawData()` before
starting the render pass in which `ImGui_ImplSDLGPU3_RenderDrawData()` is
called.


## Usage

To start using `libimgui-render-sdlgpu3` in your project, add the following `depends`
value to your `manifest`, adjusting the version constraint as appropriate:

```
depends: libimgui-render-sdlgpu3 ^1.93.0
```

Then import the library in your `buildfile`:

```
import libs = libimgui-render-sdlgpu3%lib{imgui-render-sdlgpu3}
```


## Importable targets

This package provides the following importable targets:

```
lib{imgui-render-sdlgpu3}
```

The public header is `<imgui/backends/imgui_impl_sdlgpu3.h>`.
`#include <backends/imgui_impl_sdlgpu3.h>` and `#include "imgui_impl_sdlgpu3.h"`
also work.


## Configuration variables

This package provides the following configuration variables:

```
[bool] config.libimgui_render_sdlgpu3.docking ?= false
```

`config.libimgui_render_sdlgpu3.docking` selects the upstream branch
(`docking` instead of `master`) if `libimgui` does not record it in its
`build2` metadata, that is, if it was installed by another build system (for
example, used as a system package). Otherwise it is ignored and the branch is
always the same as `libimgui`'s.
