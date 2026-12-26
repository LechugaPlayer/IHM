# Project layout

Keep Godot scenes and typed GDScript together by feature. Place project.godot at the repository root and the first bedroom scene in src/game/environment/. Use built-in engine functionality directly. The folders below describe possible locations, not required wrappers around Godot systems.

| Location | Responsibility |
|---|---|
| src/game/player/ | Movement, facing and character pose |
| src/game/mosquito/ | Flight, reactions and behavior |
| src/game/combat/ | Target selection, reach, swing timing and hit resolution |
| src/game/environment/ | Bedroom layout, interactable props and room state |
| src/game/camera/ | First-person view and aiming if extracted from bedroom.gd |
| src/game/ui/ | Crosshair and player feedback |
| src/rendering/ | Drawing, lighting and shader integration |
| src/audio/ | Sample playback for attacks, parents and the wall switch. Each insect positions its own instance of the shared wing loop. |
| src/physics/ | Collision and spatial calculations shared across features |
| src/platform/ | Window, devices and operating system integration |
| tests/ | Reproducible checks grouped by behavior |
| tools/ | Development and asset processing utilities |
| third-party/ | Vendored dependencies and licenses, if needed |
| build/ | Disposable generated outputs |

For example, combat decides whether a swing connects. The crosshair uses the same distance limit. The swing can also hit off-center. Avoid duplicating the reach calculation in UI code. A direct function call is sufficient.

## Asset ownership

Edit originals under source-assets/blender/, source-assets/textures/ and source-assets/references/ as appropriate. Put runtime content under assets/ by category (characters, mosquitoes, environments, props, shaders, audio, ui). For exported assets, document how to regenerate them when the export workflow is chosen. Keep the only copy of authored work outside build/.

The six Blender models are built by source-assets/generators/models.py. Preserve the WingLeft, WingRight and Blades node names and local pivots on export. The viewer and the room load the same GLB files. Each tool includes a fixed grip mesh. The open hand uses the same sleeve generator and is mirrored for the clap. The morning notebook in src/game/ui/shop.gd draws and handles input. Bedroom owns the balance and validates purchases. Godot animates the whole weapon, wings and fan blades at runtime.

The bedroom owns the shared wing bank, assigns each insect its sound at spawn and balances background voices after flight updates. Each mosquito owns its 3D player, distance gain and pitch. The debug inspector caps playback separately. Never use mixed volume to decide sleep or approach eligibility.

src/audio/ambience.gd owns room, window, street, hall, fan and player movement playback with a separate random generator. Bedroom passes warning and fan state each active tick and controls pause, mute and round boundaries. src/audio/master.tres sets master gain and limiting.
