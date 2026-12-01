# libimgui-platform-osx - Dear ImGui platform backend for native macOS

This is a `build2` package for the
[`Dear ImGui`](https://github.com/ocornut/imgui) native macOS (Cocoa) platform
(input/window) backend, built from the same upstream branch as `libimgui` (see
`config.libimgui.docking`). It handles mouse, keyboard, gamepad, and window
input for `libimgui` using AppKit directly, with no extra dependency. A
renderer backend (for example `libimgui-render-metal3`) is also needed.

This package is macOS-only.


## Usage

To start using `libimgui-platform-osx` in your project, add the following `depends`
value to your `manifest`, adjusting the version constraint as appropriate:

```
depends: libimgui-platform-osx ^1.93.0
```

Then import the library in your `buildfile`:

```
import libs = libimgui-platform-osx%lib{imgui-platform-osx}
```


## Importable targets

This package provides the following importable targets:

```
lib{imgui-platform-osx}
```

The public header is `<imgui/backends/imgui_impl_osx.h>`.
`#include <backends/imgui_impl_osx.h>` and `#include "imgui_impl_osx.h"` also
work. The header declares `NSView`-based entry points and is only usable from
Objective-C++ (`.mm`) consumer code.


## Configuration variables

This package provides the following configuration variables:

```
[bool] config.libimgui_platform_osx.docking ?= false
```

`config.libimgui_platform_osx.docking` selects the upstream branch
(`docking` instead of `master`) if `libimgui` does not record it in its
`build2` metadata, that is, if it was installed by another build system (for
example, used as a system package). Otherwise it is ignored and the branch is
always the same as `libimgui`'s.
