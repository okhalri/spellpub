# SpellGame – System Reference

## Project Structure

```
src/
├── ReplicatedFirst/Script/            – Loading screen
├── ReplicatedStorage/SpellSystem/
│   ├── Types.luau                     ★ ALL shared types live here
│   ├── Client/
│   │   ├── Main.luau                  – Entry point (LocalScript); creates Scene & runs spells
│   │   ├── Assets.rbxm                – Binary UI assets (Node frame, ComponentExample, etc.)
│   │   ├── Core/
│   │   │   ├── Compiler.luau          – Serialize → CompileNodes → MapSpell (topological sort)
│   │   │   └── PortTyping.luau        – Type-match helpers used by SceneFactory
│   │   ├── Data/
│   │   │   └── PortTypes.luau         ★ Port type registry (color, image, InheritsFrom chain)
│   │   └── Objects/
│   │       ├── SceneFactory.luau      – Visual node-graph editor (transactions, connections, undo/redo)
│   │       ├── NodeFactory.luau       – Instantiates Node values with UI frames
│   │       ├── ComponentFactory.luau  – Instantiates Component values with UI frames
│   │       ├── ContextFactory.luau    – Creates Context + all execution methods (Next, JumpTo, SpawnSubSpell…)
│   │       └── EntityManagerFactory.luau – Runtime entity registry + Heartbeat-driven Update loop
│   └── Shared/
│       ├── NodeTypes.luau             ★ Shared TypeData constants — import this in every node file
│       ├── Execution/
│       │   ├── NodeRegister.luau      – Requires all ModuleScripts under Shared/Nodes (GetDescendants)
│       │   ├── Executor.luau          – Wraps context.Next() in pcall; calls Stop+CleanUp
│       │   └── Validator.luau         – Parses Variable strings → typed values (Number, Vector3, Boolean…)
│       ├── Nodes/                     ★ ALL node modules live here, in category subfolders
│       │   ├── Example Node.luau
│       │   ├── Bounded Field/
│       │   │   ├── Create Bounded Field.luau
│       │   │   ├── Get Entities In Bounded Field.luau
│       │   │   └── Resize Bounded Field.luau
│       │   ├── Projectiles/
│       │   │   ├── Create Mana Bolt.luau
│       │   │   ├── Set Projectile Target.luau
│       │   │   ├── Get Projectile Target.luau
│       │   │   ├── Destroy Projectile.luau
│       │   │   ├── Launch Projectile.luau
│       │   │   └── On Projectile Hit.luau
│       │   ├── Character/
│       │   │   └── Get Caster.luau
│       │   └── Computation/
│       │       ├── For Loop.luau
│       │       ├── For Each.luau
│       │       ├── Statement End.luau
│       │       └── If Statement.luau
│       └── SpellObjects/
│           ├── Entity.luau            – Base entity factory (plain table, no metatable)
│           ├── CharacterEntity.luau   – Extends Entity with Character: Model
│           ├── CasterEntity.luau      – Extends CharacterEntity with CastingSpeed, Mana
│           ├── BoundedField.luau      – Spatial region entity
│           └── Projectile.luau        – Moving projectile entity
├── ServerScriptService/Script.server.luau
└── ServerStorage/SpellSystem/
    ├── Main.luau                      – Server stub (empty)
    └── Objects/EntityManager.luau     – Mirrors EntityManagerFactory; same API
```

---

## Core Type Contracts (Types.luau)

### Entity<Extension>
```luau
Entity<Extension> = Extension & {
    Owner: Player,
    Coordinate: CFrame,   -- current world transform; updated by Update()
    Extensions: {string}, -- e.g. {"BoundedField"}, {"Projectile"}
    Id: string,           -- GUID from HttpService
    Intent: {[string]: string},
    Update: (self, dt) -> ()?,
    CleanUp: (self) -> ()?,
}
```
Entities are **plain tables** (no metatables). Methods are assigned as fields directly.

### TypeData (discriminated union)
```luau
{ Kind = "ControlFlow", CreateSubspell: boolean }
{ Kind = "Concrete",    Set: boolean, Type: string }   -- "Entity", "Number", "BoundedField", …
{ Kind = "Generic",     Set: boolean, GenericName: string, RequiresType: string? }
```
`Set = true` means the port carries an array of that type (e.g. EntitySet).

### NodeData / NodeDataWithFunction
```luau
NodeData = {
    NodeId: string,          -- MUST match module filename (no .luau)
    NodeColor: Color3,
    ImpactScene: boolean,
    ShortDescription: string,
    Description: string,
    NodeGroup: string,       -- category label shown in the node list
    ManaCost: number,
    Complexity: number,
    Components: {ComponentData},
}
NodeDataWithFunction = NodeData & { Run: NodeFunction }
NodeFunction = (context: Context, inputs: {[string]: DataPacket<any>}) -> ({[string]: DataPacket<any>}, number?)
```
The optional second return value is a **goto node key** (jumps execution to that CompiledNode index).

### ComponentData
```luau
{
    Position: number,        -- display/order index (1-based)
    ComponentName: string,   -- used as the key in `inputs` inside Run()
    Behavior: "Input" | "Output" | "Variable",
    TypeData: TypeData,
    Required: boolean?,
    DefaultValue: string?,   -- string that Validator can parse; Variables only
    GenericId: string?,
}
```

### DataPacket<T>
```luau
{ Type: TypeData, Value: T }
```
All node inputs and outputs are wrapped in DataPackets.

### Context (ContextFactory)
Key fields nodes use at runtime:
- `context.World: WorldRoot` – parent workspace/WorldModel for new instances
- `context.EntityManager: EntityManager` – register/query entities
- `context.Caster: Entity<CasterExtension>` – the spell's caster
- `context.Spell: {number}` – ordered compiled node keys
- `context.CurrentStep: number` – index into Spell[] currently executing
- `context.SubSpells: {{number}}` – disconnected node clusters compiled separately
- `context.Outputs: {[number]: {[string]: DataPacket<any>}}` – stored per-node results

Key methods:
- `context:RegisterEntity(entity)` – registers with EntityManager + adds to OwnedEntities (auto-cleaned on CleanUp)
- `context:SpawnSubSpell(id)` – runs SubSpells[id] in a child context that inherits Outputs
- `context:Stop()` – halts current context
- `context.Spell[context.CurrentStep]` – the current node's compiled key (needed by loop nodes)

---

## SpellObjects Pattern

All factories in `Shared/SpellObjects/` return `Entity<SomeExtension>` plain tables.

**Rule**: if the object owns a BasePart/Model, call `part:SetAttribute("EntityId", entity.Id)` immediately after creating the part so `EntityManager.GetInBounds`/`GetInRange` can resolve it.

### BoundedField
- `new(owner, origin, size, shape, followOrigin, world) -> Entity<BoundedFieldExtension>`
- Animates from zero using TweenService + corner-edge wireframe parts.
- `entity:SetSize(v3)` tweens to a new size.
- `entity:GetTargets(entityManager)` delegates to `entityManager:GetInBounds(coord, size)`.
- `entity:Update(dt)` keeps the field centred on `origin` when `FollowOrigin = true`.

### Projectile
- `new(owner, origin, target, speed, lifetime, world, entityManager) -> Entity<ProjectileExtension>`
- `entityManager` is closed over so `Update()` can resolve hit entities via `GetAttribute("EntityId")`.
- Initial state is `"Spawning"` — does not move until `entity:Launch()` is called.
- `entity:Update(dt)` steers toward `Target`, raycasts, fires `OnHitBindings` on collision.
- `entity:SetTarget(entity)` updates direction immediately.
- `entity:Destroy()` sets State to `"Cancelled"` and destroys the model.

---

## Node Registry

`NodeRegister.luau` uses `system.Shared.Nodes:GetDescendants()` filtered by `IsA("ModuleScript")`.
This allows nodes to live in category subfolders. The module's **Name** is the registry key.
**NodeId inside the module must exactly match the filename** (no .luau).

---

## Execution Flow

```
scene.Signals.Run fires
  → compiler.Compile(nodes, connections)
      → CompileNodes: each Node → CompiledNode{ Id, Requires[], Variables[] }
      → MapSpell: topological sort → main Spell[], leftover clusters → SubSpells[]
  → contextFactory.new(entityManager, caster, compiledSpell)
  → context:Next()
      → JumpTo(CurrentStep+1)
          → ExecuteCurrentNode()
              → resolves inputs from context.Outputs + node.Variables
              → calls nodeFunctions[node.Id](context, inputs)
              → stores result in context.Outputs[nodeKey]
              → if goto returned, JumpTo(goto) else Next()
  → context:Stop() + context:CleanUp()
      → Unregisters all OwnedEntities → entity:CleanUp() fires
```

Max evaluations per spell: **512** (ContextFactory constant).
Each node incurs a `task.wait(caster.CastingSpeed)` delay between steps.

---

## Port Types (PortTypes.luau)

| TypeName | Color | Notes |
|---|---|---|
| Number | blue | InheritsFrom Comparable, Data |
| Vector3 | light blue | InheritsFrom Comparable, Data |
| Entity | green | |
| BoundedEntity | lighter green | InheritsFrom Entity |
| Comparable | yellow | abstract supertype |
| Data | purple | abstract supertype |
| Generic | grey | |
| ControlFlow | orange | |
| Boolean | orange-red | |
| String | amber | InheritsFrom Data |
| BoundedField | teal | |
| Projectile | muted red-purple | |

`InheritsFrom` is used by `PortTyping.DoTypesMatch()` for connection validation.

---

## Computation Nodes – SubSpell Convention

For Loop and For Each spawn **SubSpells[1]** (the first disconnected cluster from MapSpell).

Usage pattern in the editor:
1. Place loop body nodes as a **disconnected cluster** (not wired to the main chain).
2. End the body with `Statement End`.
3. Compilation separates it into SubSpells[1] automatically.
4. Body nodes reference the loop node's outputs, which are pre-set before each `SpawnSubSpell` call.

**Known limitation**: loops always target SubSpells[1]. Multiple SubSpell blocks in one spell need compiler-level control-flow annotation to route correctly.

---

## On Projectile Hit – Coroutine Yield Pattern

Uses a `BindableEvent` to bridge the Heartbeat-driven `OnHitBindings` callback back into the spell's coroutine. The spell suspends with `hitEvent.Event:Wait()`. A `task.delay(remainingLifetime)` provides a timeout so the spell cannot hang if the projectile expires without hitting anything.

Works because spell execution runs in a coroutine, and Roblox's scheduler can yield it while Heartbeat continues running `EntityManager.Update()` in the background.

---

## Adding a New Node

```luau
--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)  -- shared TypeData constants, never redeclare these inline

local node = {} :: types.NodeDataWithFunction
node.NodeId           = "My Node"       -- must match filename exactly
node.NodeColor        = Color3.new(...)
node.ImpactScene      = false
node.ShortDescription = "..."
node.Description      = "..."
node.NodeGroup        = "My Category"   -- matches the subfolder name under Nodes/
node.ManaCost         = 0
node.Complexity       = 1

node.Components = {
    { Position = 1, ComponentName = "Input",  Required = true,  Behavior = "Input",    TypeData = NT.NUMBER },
    { Position = 2, ComponentName = "Value",  Required = false, Behavior = "Variable", TypeData = NT.NUMBER, DefaultValue = "10" },
    { Position = 3, ComponentName = "Output", Required = false, Behavior = "Output",   TypeData = NT.NUMBER },
}

node.Run = function(context, inputs)
    local val = inputs["Input"].Value
    return { ["Output"] = {Type = NT.NUMBER, Value = val} }
end

return node
```

Place at `Shared/Nodes/<NodeGroup>/<NodeId>.luau`. NodeRegister auto-discovers it.
