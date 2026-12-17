#include <imgui/backends/imgui_impl_sdl3.h>

#include <SDL3/SDL.h>

#undef NDEBUG
#include <cassert>

// Smoke test: every entry point needs a live SDL_Window, which needs a
// display that a headless CI environment does not have. So only check that
// SDL3 comes through the backend's dependencies and reference the rest: the
// test runs without arguments so the branch is never taken, but the symbols
// still have to resolve at link time.

int main (int argc, char*[])
{
  assert (SDL_VERSIONNUM_MAJOR (SDL_GetVersion ()) == 3);

  if (argc > 1)
  {
    ImGui_ImplSDL3_InitForOpenGL (nullptr, nullptr);
    ImGui_ImplSDL3_InitForVulkan (nullptr);
    ImGui_ImplSDL3_InitForD3D (nullptr);
    ImGui_ImplSDL3_InitForMetal (nullptr);
    ImGui_ImplSDL3_InitForSDLRenderer (nullptr, nullptr);
    ImGui_ImplSDL3_InitForSDLGPU (nullptr);
    ImGui_ImplSDL3_InitForOther (nullptr);
    ImGui_ImplSDL3_ProcessEvent (nullptr);
    ImGui_ImplSDL3_SetGamepadMode (ImGui_ImplSDL3_GamepadMode_AutoFirst);
    ImGui_ImplSDL3_SetMouseCaptureMode (ImGui_ImplSDL3_MouseCaptureMode_Enabled);
    ImGui_ImplSDL3_NewFrame ();
    ImGui_ImplSDL3_Shutdown ();
  }
}
