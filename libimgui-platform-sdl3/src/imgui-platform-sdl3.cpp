#include <imgui-platform-sdl3.h>

#include <ostream>
#include <stdexcept>

using namespace std;

namespace imgui_platform_sdl3
{
  void say_hello (ostream& o, const string& n)
  {
    if (n.empty ())
      throw invalid_argument ("empty name");

    o << "Hello, " << n << '!' << endl;
  }
}
