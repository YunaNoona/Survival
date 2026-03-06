# 🌲 Survival Game

**A challenging survival adventure built with Godot 4.x**

[![Godot](https://img.shields.io/badge/Godot-4.5-478CBF?style=flat&logo=godot-engine)](https://godotengine.org/)
[![GDScript](https://img.shields.io/badge/GDScript-3.0-478CBF?style=flat)](https://docs.godotengine.org/en/stable/getting_started/scripting/gdscript/index.html)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)


## 📖 Overview

Dive into a challenging survival adventure where you begin alone in a dangerous open world with nothing but your hands. Gather resources, craft tools and weapons, build shelters, and fight hostile creatures as you struggle to survive. Every minute matters. Every resource matters. **How long can YOU survive?**

## ✨ Features

### 🪓 **Crafting & Gathering**
- **Resource Collection**: Gather wood, stone, plants, and rare materials from the environment
- **Crafting System**: Unlock and craft tools, weapons, consumables, and structures
- **Recipe Progression**: New recipes unlock as you level up and complete missions
- **Special Requirements**: Some items require special tools (Multitool, Tinderbox) or level requirements
- **XP Rewards**: Earn experience points for every successful craft

### 🎒 **Inventory & Equipment**
- **28-Slot Inventory**: Expandable inventory system with drag-and-drop item management
- **9-Slot Hotbar**: Quick-access hotbar for weapons, tools, and consumables
- **Equipment System**: Equip tools and weapons for combat or resource gathering
- **Skill-Based Expansion**: Unlock additional inventory slots through skill tree

### ⚔️ **Combat & Enemies**
- **Hostile Creatures**: Various animals roam the world with aggressive AI behaviors
- **Enemy AI**: Smart chase and attack patterns that adapt to player actions
- **Combat System**: Weapon-based combat with damage numbers and particle effects
- **Enemy Scaling**: Difficulty increases over time as enemies become stronger
- **Hitbox System**: Precise collision detection for combat interactions

### 🏕️ **Survival Mechanics**
- **Health System**: Manage your health with natural and combat regeneration (skill-based)
- **Energy System**: Sprint and perform actions consume energy
- **Hunger System**: Hunger decays over time; starvation causes health damage
- **Death & Respawn**: On death, you respawn at MainMenu with cleared inventory but retained level and missions
- **Stat Management**: Balance health, energy, and hunger to survive

### 🎯 **Mission System**
- **15 Progressive Missions**: Complete missions to progress through the game
- **Mission Types**:
  - Collect Items
  - Craft Items
  - Kill Enemies
  - Build Structures
- **Prerequisite System**: Missions unlock based on previous mission completion
- **Progress Tracking**: Real-time progress updates for active missions
- **XP Rewards**: Earn experience points for completing missions

### 🌳 **Skill Tree**
- **Skill Progression**: Unlock skills using earned XP
- **Skill Categories**:
  - **Combat**: Attack damage, combat regeneration
  - **Survival**: Health/energy bonuses, natural regeneration
  - **Crafting**: Recipe unlocks, weapon tier unlocks
  - **Exploration**: Movement speed, double jump, inventory expansion
- **Prerequisites**: Skills require unlocking prerequisite skills first
- **Level Scaling**: Skills can be upgraded multiple times with increasing costs

### 🌅 **Day/Night Cycle**
- **24-Hour Cycle**: Realistic day/night cycle (60 real seconds = 1 game hour)
- **Day Counter**: Track how many days you've survived
- **Time Management**: Sleep to skip time and restore stats
- **Environmental Effects**: Day/night affects gameplay and visibility

### 💾 **Save System**
- **Auto-Save**: Game automatically saves player progress
- **Save Data Includes**:
  - Player stats (health, energy, hunger)
  - Inventory and hotbar
  - Player position and rotation
  - XP, level, and unlocked skills
  - Mission progress
  - Day/time state


### 🎮 **User Interface**
- **HUD**: Health, energy, hunger bars with real-time updates
- **Crafting Menu**: Visual crafting interface with requirement display
- **Inventory UI**: Drag-and-drop inventory management
- **Skill Tree UI**: Visual node-based skill tree interface
- **Mission Menu**: Track active and completed missions
- **Settings Menu**: Graphics, audio, and control settings
- **Loading Screen**: Animated loading screen with fade transitions


## 🎮 Controls

### **PC Controls**

| Action | Key |
|--------|-----|
| Move | `W` `A` `S` `D` |
| Sprint | `Left Shift` |
| Jump | `Space` |
| Attack / Use Tool | `Left Click` |
| Interact | `F` |
| Inventory / Crafting | `E` |
| Skill Tree | `T` |
| Mission Menu | `M` |
| Pause Menu | `Esc` |
| Hotbar Slots | `1` - `9` |


## 🚀 Getting Started

### **Prerequisites**
- [Godot Engine 4.5](https://godotengine.org/download) or later
- Git (for cloning the repository)

### **Installation**

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/survival-game.git
   cd survival-game
   ```

2. **Open in Godot**
   - Launch Godot Engine
   - Click "Import" and select the `project.godot` file
   - Click "Import & Edit"

3. **Run the game**
   - Press `F5` or click the "Play" button
   - The game will start at the Main Menu

### **Project Structure**

```
Survival/
├── Assets/              # Game assets
│   ├── Audio/          # Music and SFX
│   ├── Loading/       # Loading screen images
│   ├── Meshes/         # 3D models
│   ├── Textures/       # Textures and icons
│   └── JoyStick/       # Mobile UI assets
├── Resources/          # Game resources
│   ├── Craftable/      # Crafting recipes
│   ├── Cosumables/     # Consumable items
│   ├── HittAbleObjects/# Resource nodes
│   ├── ItemResources/  # Item definitions
│   ├── Missions/       # Mission data
│   └── Skills/         # Skill definitions
├── Scenes/             # Godot scenes
│   ├── Animals/        # Enemy scenes
│   ├── Core/           # Core game scenes
│   ├── Interactive/    # Interactive objects
│   ├── Player/         # Player scene
│   └── UI/             # UI scenes
├── Scripts/            # GDScript files
│   ├── Animals/        # Enemy AI
│   ├── Config/         # Configuration and events
│   ├── Core/           # Core systems
│   ├── Crafting/       # Crafting system
│   ├── Inventory/      # Inventory system
│   ├── Missions/       # Mission system
│   ├── Player/         # Player controller
│   ├── Skills/         # Skill system
│   ├── UI/             # UI scripts
│   └── Vitality/       # Health/energy/hunger
└── project.godot       # Godot project file
```

## 🏗️ Architecture

### **Event-Driven System**
The game uses a centralized event system (`EventSystem` autoload) for decoupled communication between systems:

- **Inventory Signals**: `INV_*` - Item pickup, inventory updates
- **Player Signals**: `PLA_*` - Health, energy, hunger changes
- **Mission Signals**: `MIS_*` - Mission progress and completion
- **Skill Signals**: `SKL_*` - Skill unlocking and queries
- **Game Signals**: `GAM_*` - Fade transitions, navmesh updates

### **Autoloads**
- `EventSystem`: Central signal bus
- `XPManager`: Experience point management
- `SkillTreeManager`: Skill tree logic
- `DayTimerManager`: Day/night cycle
- `PlayerStatsTracker`: Player statistics tracking
- `MissionManager`: Mission system
- `LevelManager`: Player level system
- `SaveSystem`: Save/load functionality

### **Key Systems**

1. **Player Controller**: CharacterBody3D with movement, jumping, interaction
2. **Inventory Manager**: Array-based inventory with drag-and-drop support
3. **Crafting System**: Recipe-based crafting with cost validation
4. **Mission System**: Prerequisite-based mission progression
5. **Skill System**: XP-based skill unlocking with effects
6. **Save System**: Resource-based save/load with death handling

## 🎯 Gameplay Mechanics

### **Resource Gathering**
- **Trees**: Hit with axe to get logs
- **Boulders**: Mine with pickaxe to get stone
- **Flintstones**: Mine to get flint
- **Coal Boulders**: Mine to get coal
- **Plants**: Pick up from ground
- **Fruit**: Pick from fruit bushes
- **Mushrooms**: Pick up from ground

### **Crafting Items**
- **Tools**: Axe, Pickaxe, Multitool
- **Weapons**: Torch (also provides light)
- **Consumables**: Cooked Meat, Fruit, Mushrooms
- **Structures**: Campfire, Tent, Raft
- **Materials**: Rope, Tinderbox

### **Survival Tips**
1. **Gather Resources Early**: Collect wood, stone, and plants before nightfall
2. **Craft Tools First**: Tools make gathering much faster
3. **Manage Hunger**: Eat regularly to prevent health loss
4. **Build a Campfire**: Provides light and cooking capabilities
5. **Complete Missions**: Missions provide XP and unlock new content
6. **Invest in Skills**: Skills provide permanent bonuses
7. **Watch Your Energy**: Sprinting drains energy quickly
8. **Use Sleep Points**: Sleep to skip time and restore stats

## 🛠️ Development

### **Code Style**
- GDScript with consistent naming conventions
- Event-driven architecture for system communication
- Resource-based data management
- Modular script organization

### **Adding New Features**

1. **New Items**: Add to `Resources/ItemResources/` and update `ItemConfig.gd`
2. **New Recipes**: Create crafting resource in `Resources/Craftable/`
3. **New Missions**: Add mission resource in `Resources/Missions/`
4. **New Skills**: Add skill resource in `Resources/Skills/`
5. **New Enemies**: Create scene in `Scenes/Animals/` and add AI script


## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

**Made with ❤️ using Godot Engine**

⭐ Star this repo if you find it helpful!

</div>
