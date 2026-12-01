# Sourced into each tree's src/ scope (see buildfile).
#
./: lib{imgui-platform-osx}

intf_libs = # Interface dependencies.
impl_libs = # Implementation dependencies.

import intf_libs += libimgui%lib{imgui}

# Public headers.
#
pub = [dir_path] ../include/

pub_hdrs = $($pub/ pub_hdrs)

lib{imgui-platform-osx}: $pub/{$pub_hdrs}

# Private headers and sources as well as dependencies.
#
lib{imgui-platform-osx}: {hxx cxx mm}{**} $impl_libs $intf_libs

# __bridge_retained in imgui_impl_osx.mm retains only under ARC.
# The other two flags silence upstream warnings that are not our bug:
# a GNU ?: with the middle operand omitted, and a deprecated AppKit call.
#
if ($cxx.target.class == 'macos')
{
  cxx.coptions += -fobjc-arc -Wno-gnu-conditional-omitted-operand \
                  -Wno-deprecated-declarations
  cxx.libs += -framework Cocoa -framework Carbon -framework GameController
}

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

#obja{*}: cxx.poptions += -DLIBIMGUI_PLATFORM_OSX_STATIC_BUILD
#objs{*}: cxx.poptions += -DLIBIMGUI_PLATFORM_OSX_SHARED_BUILD

# Export options.
#
lib{imgui-platform-osx}:
{
  cxx.export.poptions = "-I$out_pfx_inc" "-I$src_pfx_inc" \
                        "-I$out_pfx_inc_unq" "-I$src_pfx_inc_unq" \
                        "-I$out_pfx_inc_unq/backends" "-I$src_pfx_inc_unq/backends"
  cxx.export.libs = $intf_libs
  cxx.pkgconfig.include = include/ include/imgui/ include/imgui/backends/
}

if ($cxx.target.class == 'macos')
  lib{imgui-platform-osx}: cxx.export.libs += -framework Cocoa -framework Carbon -framework GameController

# For pre-releases use the complete version to make sure they cannot
# be used in place of another pre-release or the final version. See
# the version module for details on the version.* variable values.
#
if $version.pre_release
  lib{imgui-platform-osx}: bin.lib.version = "-$version.project_id"
else
  lib{imgui-platform-osx}: bin.lib.version = "-$version.major.$version.minor"

# Don't install private headers.
#
hxx{*}: install = false
