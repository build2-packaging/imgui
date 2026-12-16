# libimgui-render-vulkan - Dear ImGui renderer backend for Vulkan

This is a `build2` package for the
[`Dear ImGui`](https://github.com/ocornut/imgui) Vulkan renderer backend, built
from the same upstream branch as `libimgui` (see `config.libimgui.docking`). It
renders `libimgui` draw data using [Vulkan](https://www.vulkan.org), via
`libvulkan-loader`. A platform backend (for example `libimgui-platform-glfw`)
is also needed.


## Usage

To start using `libimgui-render-vulkan` in your project, add the following `depends`
value to your `manifest`, adjusting the version constraint as appropriate:

```
depends: libimgui-render-vulkan ^1.93.0
```

Then import the library in your `buildfile`:

```
import libs = libimgui-render-vulkan%lib{imgui-render-vulkan}
```


## Importable targets

This package provides the following importable targets:

```
lib{imgui-render-vulkan}
```

The public header is `<imgui/backends/imgui_impl_vulkan.h>`.
`#include <backends/imgui_impl_vulkan.h>` and `#include "imgui_impl_vulkan.h"`
also work.


## Configuration variables

This package provides the following configuration variables:

```
[bool] config.libimgui_render_vulkan.docking ?= false
```

`config.libimgui_render_vulkan.docking` selects the upstream branch
(`docking` instead of `master`) if `libimgui` does not record it in its
`build2` metadata, that is, if it was installed by another build system (for
example, used as a system package). Otherwise it is ignored and the branch is
always the same as `libimgui`'s.
