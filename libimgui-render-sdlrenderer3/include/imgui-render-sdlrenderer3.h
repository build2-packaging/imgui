#pragma once

#include <iosfwd>
#include <string>

namespace imgui_render_sdlrenderer3
{
  // Print a greeting for the specified name into the specified
  // stream. Throw std::invalid_argument if the name is empty.
  //
  void
  say_hello (std::ostream&, const std::string& name);
}
