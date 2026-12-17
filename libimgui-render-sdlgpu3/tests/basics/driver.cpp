#include <imgui/backends/imgui_impl_sdlgpu3.h>

#include <SDL3/SDL.h>

#undef NDEBUG
#include <cassert>

// Smoke test: every entry point needs a live SDL_GPUDevice, which needs a GPU
// driver that a headless CI environment may not have. So only check the
// backend's header and that SDL3 comes through its dependencies, and
// reference the rest: the test runs without arguments so the branch is never
// taken, but the symbols still have to resolve at link time.

int main (int argc, char*[])
{
  assert (SDL_VERSIONNUM_MAJOR (SDL_GetVersion ()) == 3);

  ImGui_ImplSDLGPU3_InitInfo info;
  assert (info.Device == nullptr);
  assert (info.MSAASamples == SDL_GPU_SAMPLECOUNT_1);

  if (argc > 1)
  {
    ImGui_ImplSDLGPU3_Init (&info);
    ImGui_ImplSDLGPU3_NewFrame ();
    ImGui_ImplSDLGPU3_PrepareDrawData (nullptr, nullptr);
    ImGui_ImplSDLGPU3_RenderDrawData (nullptr, nullptr, nullptr);
    ImGui_ImplSDLGPU3_CreateDeviceObjects ();
    ImGui_ImplSDLGPU3_DestroyDeviceObjects ();
    ImGui_ImplSDLGPU3_UpdateTexture (nullptr);
    ImGui_ImplSDLGPU3_GetRenderState ();
    ImGui_ImplSDLGPU3_Shutdown ();
  }
}
