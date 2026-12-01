# Sourced into each tree's src/ scope (see buildfile).
#
./: lib{imgui-render-opengl3}

intf_libs = # Interface dependencies.
impl_libs = # Implementation dependencies.

import intf_libs += libimgui%lib{imgui}

# The platform GL library (libGL, the OpenGL framework, opengl32 or
# Emscripten's WebGL library) comes from libopengl-meta, which only sets the
# linker flags. Replace it with a real package once libglvnd is packaged for
# build2, the way libimgui-render-vulkan uses libvulkan-loader.
#
import intf_libs += libopengl-meta%lib{opengl-gl}

# On Emscripten the backend uses OpenGL ES 2 and includes the GLES headers
# from libopengl-registry instead of upstream's loader
# (imgui_impl_opengl3_loader.h).
#
emscripten = ($cxx.target.system == 'emscripten')

if $emscripten
  import impl_libs += libopengl-registry%lib{opengl-registry}

# Natively upstream's loader (imgui_impl_opengl3_loader.h) opens the GL
# library at runtime, with dlopen() (libdl on older glibc) or with
# LoadLibraryA() on Windows.
#
gl_sys_libs =
if ($cxx.target.class == 'linux')
  gl_sys_libs = -ldl

if! $empty($gl_sys_libs)
  cxx.libs += $gl_sys_libs

# Public headers.
#
pub = [dir_path] ../include/

pub_hdrs = $($pub/ pub_hdrs)

lib{imgui-render-opengl3}: $pub/{$pub_hdrs}

# Private headers and sources as well as dependencies.
#
lib{imgui-render-opengl3}: {hxx cxx}{**} $impl_libs $intf_libs

# Build options.
#
out_pfx_inc = [dir_path] $out_tree/include/
src_pfx_inc = [dir_path] $src_tree/include/
out_pfx_src = [dir_path] $out_tree/src/
src_pfx_src = [dir_path] $src_tree/src/
out_pfx_inc_unq = [dir_path] $out_tree/include/imgui/
src_pfx_inc_unq = [dir_path] $src_tree/include/imgui/

cxx.poptions =+ "-I$out_pfx_src" "-I$src_pfx_src" \
                "-I$out_pfx_inc" "-I$src_pfx_inc" \
                "-I$out_pfx_inc_unq" "-I$src_pfx_inc_unq" \
                "-I$out_pfx_inc_unq/backends" "-I$src_pfx_inc_unq/backends"

# On Windows the backend's own declarations (imgui_impl_opengl3.h) use
# IMGUI_IMPL_API, which imgui.h only defaults to IMGUI_API if it is not
# already defined. Export them by defining it directly. The
# IMGUI_API=dllimport inherited from libimgui's export options keeps
# marking libimgui's own symbols.
#
if ($cxx.target.class == 'windows')
{
  objs{*}: cxx.poptions += '-DIMGUI_IMPL_API=__declspec(dllexport)'

  # Also export the GL3W_API surface of upstream's loader
  # (imgui_impl_opengl3_loader.h): imgl3wGetProcAddress and the imgl3wProcs
  # data.
  #
  objs{*}: cxx.poptions += '-DGL3W_API=__declspec(dllexport)'
}

# Export options.
#
lib{imgui-render-opengl3}:
{
  cxx.export.poptions = "-I$out_pfx_inc" "-I$src_pfx_inc" \
                        "-I$out_pfx_inc_unq" "-I$src_pfx_inc_unq" \
                        "-I$out_pfx_inc_unq/backends" "-I$src_pfx_inc_unq/backends"
  cxx.export.libs = $intf_libs
  cxx.pkgconfig.include = include/ include/imgui/ include/imgui/backends/
}

if! $empty($gl_sys_libs)
  lib{imgui-render-opengl3}: cxx.export.libs += $gl_sys_libs

if ($cxx.target.class == 'windows')
  libs{imgui-render-opengl3}: cxx.export.poptions += '-DGL3W_API=__declspec(dllimport)'

# For pre-releases use the complete version to make sure they cannot
# be used in place of another pre-release or the final version. See
# the version module for details on the version.* variable values.
#
if $version.pre_release
  lib{imgui-render-opengl3}: bin.lib.version = "-$version.project_id"
else
  lib{imgui-render-opengl3}: bin.lib.version = "-$version.major.$version.minor"

# Don't install private headers.
#
hxx{*}: install = false
