# Sourced into each tree's src/ scope (see buildfile).
#
./: lib{imgui}

intf_libs = # Interface dependencies.
impl_libs = # Implementation dependencies.
#import xxxx_libs += libhello%lib{hello}

if $config.libimgui.freetype
  import impl_libs += libfreetype%lib{freetype}

# Public headers.
#
pub = [dir_path] ../include/

pub_hdrs = $($pub/ pub_hdrs)

lib{imgui}: $pub/{$pub_hdrs}

# Private headers and sources as well as dependencies.
#
lib{imgui}: {hxx cxx}{** -imgui_freetype}
lib{imgui}: cxx{imgui_freetype}: include = $config.libimgui.freetype
lib{imgui}: $impl_libs $intf_libs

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
                "-I$out_pfx_inc_unq" "-I$src_pfx_inc_unq"

# imgui_stdlib.cpp includes "imgui_stdlib.h" from its own directory.
#
cxx.poptions += "-I$out_pfx_inc_unq/misc/cpp" "-I$src_pfx_inc_unq/misc/cpp"

# imgui_freetype.cpp includes "imgui_freetype.h" from its own directory.
# imgui_draw.cpp includes "misc/freetype/imgui_freetype.h" via -I include/imgui/.
#
if $config.libimgui.freetype
  cxx.poptions += -DIMGUI_ENABLE_FREETYPE \
                  "-I$out_pfx_inc_unq/misc/freetype" \
                  "-I$src_pfx_inc_unq/misc/freetype"

# The imconfig.h options (see build/root.build). They change what the public
# headers declare, so these macros are also exported.
#
imconfig_poptions =

if $config.libimgui.disable
  imconfig_poptions += -DIMGUI_DISABLE
if $config.libimgui.disable_demo_windows
  imconfig_poptions += -DIMGUI_DISABLE_DEMO_WINDOWS
if $config.libimgui.disable_metrics_window
  imconfig_poptions += -DIMGUI_DISABLE_DEBUG_TOOLS # Renamed upstream in 1.88.
if $config.libimgui.disable_obsolete_functions
  imconfig_poptions += -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS
if $config.libimgui.use_bgra_packed_color
  imconfig_poptions += -DIMGUI_USE_BGRA_PACKED_COLOR
if $config.libimgui.use_wchar32
  imconfig_poptions += -DIMGUI_USE_WCHAR32
if $config.libimgui.use_32bit_indices
  imconfig_poptions += '-DImDrawIdx=unsigned int'
if $config.libimgui.debug_highlight_all_id_conflicts
  imconfig_poptions += -DIMGUI_DEBUG_HIGHLIGHT_ALL_ID_CONFLICTS

cxx.poptions += $imconfig_poptions

# Export the API (functions and data, e.g., the GImGui pointer in
# imgui_internal.h) from the DLL. IMGUI_API defaults to empty (see
# imgui.h), so only override it for the shared build/import side.
#
if ($cxx.target.class == 'windows')
  objs{*}: cxx.poptions += '-DIMGUI_API=__declspec(dllexport)'

# Export options.
#
# include/ is the prefixed form (<imgui/imgui.h>). include/imgui/ is the
# optional unqualified form ("imgui.h", <misc/freetype/imgui_freetype.h>).
#
lib{imgui}:
{
  cxx.export.poptions = "-I$out_pfx_inc" "-I$src_pfx_inc" \
                        "-I$out_pfx_inc_unq" "-I$src_pfx_inc_unq"
  cxx.export.libs = $intf_libs
  cxx.pkgconfig.include = include/ include/imgui/
}

# The backends follow the branch libimgui is built from, also when it is
# installed (the metadata then comes from its pkg-config file).
#
lib{imgui}:
{
  export.metadata = 1 libimgui
  libimgui.docking = [bool] $docking
}

# imgui_internal.h defines IMGUI_ENABLE_STB_TRUETYPE unless this macro is
# already set, so consumers must see the same value as the library.
#
if $config.libimgui.freetype
  lib{imgui}: cxx.export.poptions += -DIMGUI_ENABLE_FREETYPE

lib{imgui}: cxx.export.poptions += $imconfig_poptions

if ($cxx.target.class == 'windows')
  libs{imgui}: cxx.export.poptions += '-DIMGUI_API=__declspec(dllimport)'

# For pre-releases use the complete version to make sure they cannot
# be used in place of another pre-release or the final version. See
# the version module for details on the version.* variable values.
#
if $version.pre_release
  lib{imgui}: bin.lib.version = "-$version.project_id"
else
  lib{imgui}: bin.lib.version = "-$version.major.$version.minor"

# Don't install private headers.
#
hxx{*}: install = false
