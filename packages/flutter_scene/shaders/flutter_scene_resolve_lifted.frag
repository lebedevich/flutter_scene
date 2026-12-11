// The resolve pass for color grading that shows black above zero (a lift, a
// contrast below one, or a LUT). Same body as flutter_scene_resolve.frag,
// with the display of black subtracted from light added over the content
// behind the scene.
#define FLUTTER_SCENE_RESOLVE_LIFTED_BLACK
#include <flutter_scene_resolve.frag>
