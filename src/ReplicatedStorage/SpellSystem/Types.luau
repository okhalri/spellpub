--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local system = ReplicatedStorage.SpellSystem

local signal = require(ReplicatedStorage.Dependencies.Signal)

export type NodeFrame = typeof(system.Client.Assets.Node)
export type ComponentFrame = typeof(system.Client.Assets.ComponentExample)

export type Entity<Extension = {}> = Extension & {
	Update: (self: Entity<Extension>, dt: number) -> ()?,
	CleanUp: (self: Entity<Extension>) -> ()?,
	Owner: Player,	
	Coordinate: CFrame,
	Extensions: {string},
	Id: string,	
	Intent: {[string]: string}
}

export type AnyExtension = {[string]: any}

export type ModelExtension = {
	Model: Model,
}

export type BulletExtension = ModelExtension & {
	OriginEntity: Entity<CharacterExtension>,
	FiredAt: number,
	
	Origin: Vector3,
	Velocity: Vector3
}

export type CharacterExtension = {
	Character: Model,
}

export type SpellExtension = {
	SpellContext: Context,
}

export type CasterExtension = CharacterExtension & {
	CastingSpeed: number,
	Mana: number,
}

export type TypeData = {
	Kind: "ControlFlow",
	CreateSubspell: boolean,
} | { 
	Kind: "Concrete", 
	Set: boolean,
	Type: string 
} | { 
	Kind: "Generic", 
	Set: boolean,
	GenericName: string, 
	RequiresType: string?
}

export type PortType = {
	TypeName: string,
	InheritsFrom: {string},
	
	Color: Color3,
	Image: {
		Set: string,
		Single: string,
	},
}

export type SerializedNode = {
	UniqueId: string,
	NodeId: string,
	Values: {[string]: string},
	GenericTypes: {[string]: string},
	Position: Vector2,
	Connections: {{
		From: {
			Node: string,
			Component: string
		},
		To: {
			Node: string,
			Component: string
		}	
	}}
}

export type ComponentData = {
	Position: number,
	ComponentName: string,
	
	DefaultValue: string?,
	Required: boolean?,
	Behavior: "Variable" | "Input" | "Output",
	TypeData: TypeData,
	GenericId: string?,
}

export type NodeData = {
	NodeId: string,
	ImpactScene: boolean,
	NodeColor: Color3,
	
	ShortDescription: string,
	Description: string,
	NodeGroup: string,
	
	ManaCost: number,
	Complexity: number,
	
	Components: {ComponentData},
}

export type Node = {
	NodeId: string,
	UniqueId: string,
	Frame: NodeFrame,
	Position: Vector2,
	Components: {Component},
	Generics: {[string]: string},
	ImpactScene: boolean,
}

export type Component = {
	Frame: ComponentFrame,
	ComponentName: string,
	Behavior: "Input" | "Output" | "Variable",
	Type: TypeData,
	Parent: Node,
	
	BoundConnection: Connection?,
	
	CurrentValue: string?,
	DefaultValue: string?,
	
	GenericId: string?,
	Required: boolean?,
}

export type Connection = {
	Path2D: Path2D,
	From: {
		Node: Node,
		Component: Component
	},
	Type: "Data" | "ControlFlow",
	To: {
		Node: Node,
		Component: Component
	},
}

export type SavableNode = {
	Id: string,
	Position: {X: number, Y: number},
	Variables: {
		[string]: string
	},
}

export type SavableConnection = {
	From: number,
	To: number,
	FromPort: string,
	ToPort: string
}

export type SavableSpell = {
	Nodes: { SavableNode },
	Connections: { SavableConnection }
}

export type SpellGraph = {
	Nodes: {Node},
	Connections: {Connection}
}

export type NodeDataWithFunction = NodeData & {Run: NodeFunction}


export type MapConnection = {
	To: {[number]: boolean}, 
	From: {[number]: boolean}
}

export type MapContext = {
	Visited: {boolean},
	Connections: {MapConnection}
}

export type TopoSortContext = {
	Visited: {boolean},
	Storage: {boolean},
	Connections: {MapConnection},
	Result: {number}
}

export type NodeVariable = {
	Name: string,
	Value: DataPacket<any>
}

export type NodeRequire = {
	InputName: string,
	Filled: false,
	FallbackValue: DataPacket<string>?
} | {
	OutputName: string,
	ControlFlow: boolean?,
	Filled: true,
	From: number,
	InputName: string,
}

export type CompiledNode = {
	Id: string,
	Requires: {NodeRequire},
	Variables: {NodeVariable}
}

export type DataPacket<T> = {
	Type: TypeData,
	Value: T
}

export type CompiledSpell = {
	Nodes: {CompiledNode},
	Spell: {number},
	SubSpells: {{number}}
}

export type Context = {
	World: WorldRoot,
	EntityManager: EntityManager,
	RunContext: "Client" | "Server",
	
	Nodes: {CompiledNode},
	Spell: {number},
	SubSpells: {{number}},
	
	Outputs: {[number]: {[string]: DataPacket<any>}},
	
	Caster: Entity<CasterExtension>,
	OwnedEntities: {Entity<AnyExtension>},
	
	TotalEvaluations: number,
	CurrentStep: number,
	State: "Starting" | "Halted" | "Running" | "Subspell",
	
	
	SpellId: string,
	StartTime: number,
	
	EvaluateDataPacket: <T>(self: Context, packet: DataPacket<T>) -> (T?),
	JumpTo: (self: Context, to: number) -> (),
	Next: (self: Context) -> (),
	Run: (self: Context) -> (),
	ExecuteCurrentNode: (self: Context) -> (number?), -- if jumps to another node, that node's Id is returned.
	SpawnSubSpell: (self: Context, id: number) -> (),
	Stop: (self: Context) -> (),
	RegisterEntity: (self: Context, Entity<AnyExtension>) -> (), 
	CleanUp: (self: Context) -> ()
}

export type EntityManager = {
	EntityById: { [string]: Entity<AnyExtension> },
	World: WorldRoot,
	_UpdateConnection: RBXScriptConnection,

	Register: (self: EntityManager, entity: Entity<AnyExtension>) -> (),
	Unregister: (self: EntityManager, entity: Entity<AnyExtension>) -> (),
	Destroy: (self: EntityManager) -> (),

	GetById: (self: EntityManager, id: string) -> (Entity<AnyExtension>?),
	GetInRange: (self: EntityManager, origin: Vector3, range: number) -> ({ Entity<AnyExtension> }),
	GetInBounds: (self: EntityManager, cFrame: CFrame, size: Vector3) -> ({ Entity<AnyExtension> }),
	
	Filter: (self: EntityManager, predicate: (Entity<AnyExtension>) -> boolean) -> ({ Entity<AnyExtension> }),
	GetWithExtension: <T>(self: EntityManager, extensionKey: string) -> ({ Entity<T> }),
	GetOwnedBy: (self: EntityManager, owner: Player) -> ({ Entity<AnyExtension> }),
	
	Update: (self: EntityManager, dt: number) -> (),
}

export type NodeFunction = (context: Context, inputs: {[string]: DataPacket<any>}) -> ({[string]: DataPacket<any>}, number?)

-- Extension for entities that represent spatial bounding regions.
-- Parts tagged with "BoundedField" in Extensions[].
export type BoundedFieldExtension = {
	_Part: BasePart,
	Size: Vector3,
	Shape: Enum.PartType,
	FollowOrigin: boolean,
	Rules: {any},
	-- Resizes the field with a tween animation.
	SetSize: (Entity<BoundedFieldExtension>, Vector3) -> (),
	-- Returns all registered entities spatially inside the field.
	GetTargets: (Entity<BoundedFieldExtension>, EntityManager) -> {Entity<AnyExtension>},
}

-- Extension for entities that represent moving projectiles.
-- Parts tagged with "Projectile" in Extensions[].
export type ProjectileExtension = {
	_Model: BasePart,
	Target: Entity<AnyExtension>?,
	SeekStrength: number,
	Speed: number,
	State: "Spawning" | "Flying" | "PostHit" | "Cancelled",
	Direction: Vector3,
	Lifetime: number,
	SpawnTime: number,
	-- Callbacks fired with (hitEntity?, hitPosition) when the projectile collides.
	OnHitBindings: {(Entity<AnyExtension>?, Vector3) -> ()},
	-- Transitions State from "Spawning" to "Flying".
	Launch: (Entity<ProjectileExtension>) -> (),
	-- Updates the seek direction toward a new target.
	SetTarget: (Entity<ProjectileExtension>, Entity<AnyExtension>) -> (),
	-- Immediately destroys the projectile model and cancels movement.
	Destroy: (Entity<ProjectileExtension>) -> (),
}

export type VisualizerWorld = {

}

export type TransactionAction = {
	Name: string, 
	Value: any
}

export type Transaction = {
	TransactionName: string,
	Actions: {TransactionAction}
}

export type Scene = {
	SpellName: string,
	LastSave: number,
	HasUnsavedChanges: boolean,
	
	GridZoom: number,
	DisplayZoom: number,
	DisplayAngle: number,
	DisplayRotation: number,
	DisplayLastInteraction: number,
	
	Complexity: number,
	SnapToGrid: boolean,
	GridSize: number,
	
	UiObjects: {
		UiScale: UIScale,
		Container: ImageLabel,
		Viewport: ViewportFrame,
		ViewportCamera: Camera,
		NodeList: CanvasGroup,
		ScreenGui: ScreenGui
	},
	
	Signals: {
		Run: signal.Signal<>,
		Stop: signal.Signal<>
	},
	
	SimulationSuspended: boolean,
	
	CurrentContext: Context?,
	CurrentTransactionIndex: number,
	CurrentTransactionId: string?,

	CurrentTransactionStorage: {TransactionAction},
	Transactions: {Transaction},
	
	NodesById: {[string]: Node},
	Connections: {Connection},
	Selection: {Node},
	RblxConnections: {RBXScriptConnection},
	
	SetZoom: (self: Scene, zoom: number) -> (),
	SetSnapToGrid: (self: Scene, enabled: boolean) -> (),
	SnapAllNodesToGrid: (self: Scene) -> (),
	OrganizeGraph: (self: Scene) -> (),
	
	CreateNode: (self: Scene, nodeId: string) -> (Node),
	CreateNodeFromSavableNode: (self: Scene, savableNode: SavableNode) -> (Node),
	SetNodePosition: (self: Scene, node: Node, position: Vector2) -> (),
	RemoveNode: (self: Scene, node: Node) -> (),
	UpdateConnectionsBoundToNode: (self: Scene, node: Node) -> (),
	UpdateNodeGeneric: (self: Scene, node: Node) -> (),
	
	
	SelectNode: (self: Scene, node: Node, additive: boolean?) -> (),
	UnselectNode: (self: Scene, node: Node, manualRemoval: boolean?) -> (),
	SelectRegion: (self: Scene, c1: Vector2, c2: Vector2, additive: boolean?) -> (),
	UnselectRegion: (self: Scene, c1: Vector2, c2: Vector2) -> (),
	QueryRegion: (self: Scene, c1: Vector2, c2: Vector2) -> ({Node}),
	AssignSelection: (self: Scene, newSelection: {Node}) -> (),
	ClearSelection: (self: Scene) -> (),
	CloneSelection: (self: Scene) -> ({Node}),
	DeleteSelection: (self: Scene) -> (),
	
	CanCreateConnection: (self: Scene, from: Component, to: Component) -> (boolean),
	CreateConnection: (self: Scene, from: Component, to: Component) -> (Connection),
	
	UpdateConnection: (self: Scene, connection: Connection) -> (),
	
	RemoveConnection: (self: Scene, connection: Connection) -> (),
	RemoveConnectionsForNode: (self: Scene, node: Node) -> (),
	
	ValidateConnection: (self: Scene, connection: Connection) -> (boolean),
	ValidateAllConnections: (self: Scene, node: Node?) -> ({Pass: {Connection}, Fail: {Connection}}),

	GetRelativePositionFromAbsolutePosition: (self: Scene, absolute: Vector2) -> (UDim2),
	
	SaveCurrentGraph: (self: Scene) -> (SavableSpell),
	LoadSavedGraph: (self: Scene, graph: SavableSpell) -> (),
	
	Undo: (self: Scene) -> (),
	Redo: (self: Scene) -> (),
	CanUndo: (self: Scene) -> (boolean),
	CanRedo: (self: Scene) -> (boolean),
	
	BeginTransaction: (self: Scene, label: string?) -> (),
	RegisterTransactionEvent: (self: Scene, event: string, value: any?) -> (),
	EndTransaction: (self: Scene) -> (),
	
	SuspendLayout: (self: Scene) -> (),
	ResumeLayout: (self: Scene) -> (),
	
	DetectCycles: (self: Scene) -> ({{Node}}),
	GetConnectedSubgraph: (self: Scene, node: Node) -> ({Node}),
	
	Clear: (self: Scene) -> (),
}

return nil
