# libimgui-render-dx12 - Dear ImGui renderer backend for Direct3D 12

This is a `build2` package for the
[`Dear ImGui`](https://github.com/ocornut/imgui) Direct3D 12 renderer backend,
built from the same upstream branch as `libimgui` (see
`config.libimgui.docking`). It renders `libimgui` draw data using Direct3D 12,
via the portable `libdirectx-headers` (and `libdirectx-guids`) headers rather
than the Windows SDK's own copies. A platform backend (for example
`libimgui-platform-win32`) is also needed.

This package is Windows-only.


## Usage

To start using `libimgui-render-dx12` in your project, add the following `depends`
value to your `manifest`, adjusting the version constraint as appropriate:

```
depends: libimgui-render-dx12 ^1.93.0
```

Then import the library in your `buildfile`:

```
import libs = libimgui-render-dx12%lib{imgui-render-dx12}
```


## Importable targets

This package provides the following importable targets:

```
lib{imgui-render-dx12}
```

The public header is `<imgui/backends/imgui_impl_dx12.h>`.
`#include <backends/imgui_impl_dx12.h>` and `#include "imgui_impl_dx12.h"` also
work.


## Configuration variables

This package provides the following configuration variables:

```
[bool] config.libimgui_render_dx12.docking ?= false
```

`config.libimgui_render_dx12.docking` selects the upstream branch
(`docking` instead of `master`) if `libimgui` does not record it in its
`build2` metadata, that is, if it was installed by another build system (for
example, used as a system package). Otherwise it is ignored and the branch is
always the same as `libimgui`'s.
