# libimgui-platform-sdl3 - Dear ImGui platform backend for SDL3

This is a `build2` package for the
[`Dear ImGui`](https://github.com/ocornut/imgui) SDL3 platform (input/window)
backend, built from the same upstream branch as `libimgui` (see
`config.libimgui.docking`). It handles mouse, keyboard, gamepad, and window
input for `libimgui` via [SDL3](https://www.libsdl.org), from `libsdl3`. A
renderer backend (for example `libimgui-render-sdlgpu3`,
`libimgui-render-sdlrenderer3`, `libimgui-render-vulkan`, or
`libimgui-render-opengl3`) is also needed.


## Usage

To start using `libimgui-platform-sdl3` in your project, add the following `depends`
value to your `manifest`, adjusting the version constraint as appropriate:

```
depends: libimgui-platform-sdl3 ^1.93.0
```

Then import the library in your `buildfile`:

```
import libs = libimgui-platform-sdl3%lib{imgui-platform-sdl3}
```


## Importable targets

This package provides the following importable targets:

```
lib{imgui-platform-sdl3}
```

The public header is `<imgui/backends/imgui_impl_sdl3.h>`.
`#include <backends/imgui_impl_sdl3.h>` and `#include "imgui_impl_sdl3.h"` also
work. The SDL3 headers (`<SDL3/SDL.h>` and so on) come with it, from
`libsdl3`.


## Configuration variables

This package provides the following configuration variables:

```
[bool] config.libimgui_platform_sdl3.docking ?= false
```

`config.libimgui_platform_sdl3.docking` selects the upstream branch
(`docking` instead of `master`) if `libimgui` does not record it in its
`build2` metadata, that is, if it was installed by another build system (for
example, used as a system package). Otherwise it is ignored and the branch is
always the same as `libimgui`'s.
