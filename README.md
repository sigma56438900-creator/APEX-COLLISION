# APEX COLLISION

A mobile-first 3D racing game focused on responsive vehicle handling, believable impacts, and dynamic visual damage.

## Technology

- Godot 4.x
- GDScript
- Mobile renderer
- Android and iOS targets
- Landscape orientation

## Project goals

- Arcade-simulation driving with tunable vehicle physics
- Runtime body deformation and detachable vehicle parts
- Tire marks, smoke, sparks, and impact feedback
- Layered vehicle audio
- Touch controls and optional device motion steering
- Scalable graphics settings for mid-range mobile devices

## Development milestones

1. **Project Foundation** - project configuration, scene entry point, global managers.
2. **Vehicle Physics** - vehicle rig, suspension, steering, drivetrain, and mobile input.
3. **Vehicle Damage** - deformation, detachable parts, and damage effects.
4. **Visual Effects & Environment** - track, lighting, materials, particles, and tire marks.
5. **Audio System** - engine, tires, impacts, and environment.
6. **UI & Gameplay** - garage, race flow, HUD, pause, and results.
7. **Mobile Optimization** - profiling, LOD, pooling, texture compression, and exports.

## Performance target

Target: 60 FPS on representative mid-range phones. Performance claims will be validated with profiling on real devices; visual effects and quality settings will scale to hardware.

## Current status

Milestone 1 foundation is being established.


## GitHub integration

The repository includes a GitHub Actions workflow at `.github/workflows/godot-cloud-build.yml`. It is configured to validate the Godot project and export an Android debug APK on pushes to `main`, pull requests, or manual dispatch. The Android export preset is stored in `export_presets.cfg`.

See [GitHub + Godot workflow](docs/GITHUB_GODOT_SETUP.md) for APK artifact retrieval, editor-side Git plugin setup, and the distinction between temporary CI runners and a persistent graphical cloud editor.
