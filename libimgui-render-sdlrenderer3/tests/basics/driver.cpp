#include <imgui/backends/imgui_impl_sdlrenderer3.h>

#include <SDL3/SDL.h>

#undef NDEBUG
#include <cassert>

// Smoke test: every entry point needs a live SDL_Renderer, which needs a
// window and so a display that a headless CI environment does not have. So
// only check that SDL3 comes through the backend's dependencies and reference
// the rest: the test runs without arguments so the branch is never taken, but
// the symbols still have to resolve at link time.

int main (int argc, char*[])
{
  assert (SDL_VERSIONNUM_MAJOR (SDL_GetVersion ()) == 3);

  if (argc > 1)
  {
    ImGui_ImplSDLRenderer3_Init (nullptr);
    ImGui_ImplSDLRenderer3_NewFrame ();
    ImGui_ImplSDLRenderer3_RenderDrawData (nullptr, nullptr);
    ImGui_ImplSDLRenderer3_CreateDeviceObjects ();
    ImGui_ImplSDLRenderer3_DestroyDeviceObjects ();
    ImGui_ImplSDLRenderer3_UpdateTexture (nullptr);
    ImGui_ImplSDLRenderer3_GetRenderState ();
    ImGui_ImplSDLRenderer3_Shutdown ();
  }
}
