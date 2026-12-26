# APEX COLLISION project structure

The repository is organized by runtime responsibility. Keep generated Godot data out of Git; commit source scenes, scripts, resources, and licensed source assets.

```text
.
├── .github/workflows/          # Godot CI and Android export
├── assets/
│   ├── models/                 # Source and imported 3D models
│   ├── textures/               # PBR textures and atlases
│   ├── audio/                  # Engine, tire, impact and ambience audio
│   ├── fonts/                  # UI fonts and licenses
│   └── hdri/                   # Environment source maps
├── docs/                       # Architecture and production notes
├── resources/
│   ├── car_stats/              # Vehicle tuning Resources
│   └── track_data/             # Track metadata and configuration
├── scenes/
│   ├── main/                   # Application entry scene
│   ├── menu/                   # Garage and menu scenes
│   ├── tracks/                 # Race environments
│   ├── cars/                   # Vehicle scenes and variants
│   ├── ui/                     # HUD, pause and result screens
│   └── fx/                     # Reusable visual effect scenes
├── scripts/
│   ├── car/                    # Vehicle control and suspension
│   ├── damage/                 # Damage model and detachable parts
│   ├── audio/                  # Runtime audio controllers
│   ├── ui/                     # UI behaviour
│   ├── managers/               # Autoloads and game flow
│   └── utils/                  # Shared helpers and pools
├── shaders/                    # Mobile-compatible spatial shaders
├── project.godot
└── export_presets.cfg
```

## Physics layer contract

| Layer | Name | Intended use |
|---|---|---|
| 1 | World | Track, barriers and static environment |
| 2 | Vehicles | Vehicle chassis and wheel queries |
| 3 | DetachableParts | Detached doors, bumpers and body parts |
| 4 | Triggers | Checkpoints, race zones and interaction volumes |
| 5 | Debris | Small collision debris and temporary fragments |

Raycast suspension should query World and explicitly exclude the owning vehicle and its detachable parts.

## Mobile rendering contract

The project uses Godot's Mobile renderer. Use baked lighting for static track geometry where practical, keep dynamic shadow casters limited, and make screen-space or particle effects quality-scalable. ACES tonemapping, reflection probes and final environment settings belong to the garage/track environment resources and will be introduced with those scenes rather than as invalid global project settings.

Do not claim a performance target has been met until it has been profiled on representative physical devices.
