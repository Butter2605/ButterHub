--#region Helper types
type GenericFunction<A..., R...> = (A...) -> R...
type GenericScript = LocalScript | ModuleScript
type AnyFunction = <A..., R...>(A...) -> R...
type AnyTable = { [any]: any }
type AnyArray = { any }
type BuiltIn = nil | string | number | boolean
type BooleanNumber = number 
type Metamethods =
    "__index" |
    "__newindex" |
    "__call" |
    "__concat" |
    "__unm" |
    "__add" |
    "__sub" |
    "__mul" |
    "__div" |
    "__idiv" |
    "__mod" |
    "__pow" |
    "__tostring" |
    "__metatable" |
    "__eq" |
    "__lt" |
    "__le" |
    "__mode" |
    "__len" |
    "__iter" |
    "__namecall"
--#endregion
    
--#region Cache
type cache = {
    iscached: (object: Instance) -> boolean,
    invalidate: (object: Instance) -> (),
    replace: (object: Instance, newObject: Instance) -> (),
}
declare cache: cache
--#endregion

--#region Closures
declare function checkcaller(): boolean
declare function clonefunction<A..., R...>(function_to_clone: GenericFunction<A..., R...>): GenericFunction<A..., R...>
declare function getfunctionhash(function_to_hash: AnyFunction): string
declare function hookfunction<A..., R...>(function_to_hook: GenericFunction<A..., R...>, hook: GenericFunction<A..., R...>): GenericFunction<A..., R...>
declare function hookmetamethod<A..., R...>(object: AnyTable | Instance, metamethod_name: string, hook: GenericFunction<A..., R...>): GenericFunction<A..., R...>
declare function iscclosure(func: AnyFunction): boolean
declare function isexecutorclosure(func: AnyFunction): boolean
declare function islclosure(func: AnyFunction): boolean
declare function newcclosure<A..., R...>(function_to_wrap: GenericFunction<A..., R...>): GenericFunction<A..., R...>
declare function restorefunction(functionToRestore: AnyFunction): ()

declare function getnamecallmethod(): string
declare function setnamecallmethod(method: string): ()
--#endregion

--#region Console
declare function rconsoleclear(): ()
declare function rconsolecreate(): ()
declare function rconsoledestroy(): ()
declare function rconsoleinput(): string
declare function rconsoleprint(text: string): ()
declare function rconsolesettitle(title: string): ()
--#endregion

--#region Cryptography
type CryptCipherMode = "CBC" | "ECB" | "CTR" | "CFB" | "OFB" | "GCM"
type CryptHashAlgorithm = "shA" | "sha384" | "sha512" | "md5" | "sha256" | "sha3-224" | "sha3-256" | "sha3-512"
type crypt = {
    base64decode: (data: string) -> string,
    base64encode: (data: string) -> string,

    encrypt: (data: string, key: string, iv: string?, mode: CryptCipherMode?) -> (string, string),
    decrypt: (data: string, key: string, iv: string, mode: CryptCipherMode) -> string,
    generatebytes: (size: number) -> string,
    generatekey: () -> string,
    hash: (data: string, algorithm: CryptHashAlgorithm) -> string,
}
declare crypt: crypt
--#endregion

--#region Debug
type DebugInfo = {
    source: string,
    short_src: string,
    func: AnyFunction,
    what: "Lua" | "C",
    currentline: number,
    name: string,
    nups: number,
    numparams: number,
    is_vararg: BooleanNumber,
}
type debug = {
    getconstant: (func_or_level: AnyFunction | number, index: number) -> BuiltIn,
    getconstants: (func_or_level: AnyFunction | number) -> { BuiltIn },
    getproto: ((func_or_level: AnyFunction | number, index: number, activated: true) -> { AnyFunction }) &
              ((func_or_level: AnyFunction | number, index: number, activated: false?) -> AnyFunction),
    getprotos: (func_or_level: AnyFunction | number) -> { AnyFunction },
    getstack: (level: number, index: number?) -> any | AnyArray,
    getupvalue: (func_or_level: AnyFunction | number, index: number) -> any,
    getupvalues: (func_or_level: AnyFunction | number) -> AnyArray?,
    setconstant: (func_or_level: AnyFunction | number, index: number, value: BuiltIn) -> (),
    setstack: (level: number, index: number, value: any) -> (),
    setupvalue: (func_or_level: AnyFunction | number, index: number, value: any) -> (),

    getinfo: (func_or_level: AnyFunction | number) -> DebugInfo,
}
declare debug: debug & typeof(debug)
--#endregion

--#region Drawing
declare extern type DrawingObject with
    Visible: boolean
    ZIndex: number
    Transparency: number
    Color: Color3
    __OBJECT_EXISTS: boolean
    function Remove(self)
    function Destroy(self)
end
declare extern type DrawingLine extends DrawingObject with
    Thickness: number
    From: Vector2
    To: Vector2
end
declare extern type DrawingText extends DrawingObject with
    Text: string
    Size: number
    Center: boolean
    Outline: boolean
    OutlineColor: Color3
    Position: Vector2
    TextBounds: Vector2 
end
declare extern type DrawingImage extends DrawingObject with
    Data: string 
    Size: Vector2
    Position: Vector2
    Rounding: number
end
declare extern type DrawingCircle extends DrawingObject with
    Thickness: number
    NumSides: number
    Radius: number
    Filled: boolean
    Position: Vector2
end
declare extern type DrawingSquare extends DrawingObject with
    Thickness: number
    Size: Vector2
    Position: Vector2
    Filled: boolean
end
declare extern type DrawingQuad extends DrawingObject with
    Thickness: number
    PointA: Vector2
    PointB: Vector2
    PointC: Vector2
    PointD: Vector2
    Filled: boolean
end
declare extern type DrawingTriangle extends DrawingObject with
    Thickness: number
    PointA: Vector2
    PointB: Vector2
    PointC: Vector2
    Filled: boolean
end
type DrawingFonts = {
    UI: number,
    System: number,
    Plex: number,
    Monospace: number,
}
export type DrawingNewTypes = "Line" | "Text" | "Image" | "Circle" | "Square" | "Quad" | "Triangle"
export type DrawingNewFunction =
    (("Line") -> DrawingLine)
    & (("Text") -> DrawingText)
    & (("Image") -> DrawingImage)
    & (("Circle") -> DrawingCircle)
    & (("Square") -> DrawingSquare)
    & (("Quad") -> DrawingQuad)
    & (("Triangle") -> DrawingTriangle)
export type Drawing = {
    Fonts: DrawingFonts,
    new: DrawingNewFunction
}
declare Drawing: Drawing
declare function cleardrawcache(): ()
declare function getrenderproperty(drawing: DrawingObject, property: string): any
declare function isrenderobj(object: any): boolean
declare function setrenderproperty(drawing: DrawingObject, property: string, value: any): ()
--#endregion

--#region Environment
type FunctionFilterOptions = {
    Name: string?,
    IgnoreExecutor: boolean?,
    Hash: string?,
    Constants: AnyArray?,
    Upvalues: AnyArray?,
}
type TableFilterOptions = {
    Keys: AnyArray?,
    Values: AnyArray?,
    KeyValuePairs: AnyTable?,
    Metatable: any?,
}
declare getgc:
    ((include_tables: false?) -> AnyArray)
    & ((include_tables: true) -> { any | AnyArray })
declare function getgenv(): AnyTable
declare function getreg(): AnyArray
declare function getrenv(): AnyTable
declare filtergc: (
    (filter_type: "table", filter_options: TableFilterOptions, return_one: true) -> AnyTable?
) & (
    (filter_type: "table", filter_options: TableFilterOptions, return_one: false?) -> { AnyTable }
) & (
    (filter_type: "function", filter_options: FunctionFilterOptions, return_one: true) -> AnyFunction?
) & (
    (filter_type: "function", filter_options: FunctionFilterOptions, return_one: false?) -> { AnyFunction }
)
--#endregion

--#region Filesystem
declare function appendfile(path: string, contents: string): ()
declare function delfile(path: string): ()
declare function delfolder(path: string): ()
declare function getcustomasset(path: string): string
declare function isfile(path: string): boolean
declare function isfolder(path: string): boolean
declare function listfiles(path: string): { string }
declare function loadfile(path: string): (AnyFunction?, string?)
declare function makefolder(path: string): ()
declare function readfile(path: string): string
declare function writefile(path: string, data: string): ()

declare function dofile(path: string): ()
--#endregion

--#region Input
declare function isrbxactive(): boolean
declare function mouse1click(): ()
declare function mouse1press(): ()
declare function mouse1release(): ()
declare function mouse2click(): ()
declare function mouse2press(): ()
declare function mouse2release(): ()
declare function mousemoveabs(x: number, y: number): ()
declare function mousemoverel(x: number, y: number): ()
declare function mousescroll(pixels: number): ()
--#endregion

--#region Instances
declare function cloneref<T>(object: T): T
declare function compareinstances(object1: Instance, object2: Instance): boolean
declare function fireclickdetector(object: ClickDetector, distance: number?, event: ("MouseClick" | "MouseHoverEnter" | "MouseHoverLeave" | "RightMouseClick")?): ()
declare function fireproximityprompt(object: ProximityPrompt): ()
declare function firetouchinterest(part: BasePart, part2: BasePart, toggle: (boolean | BooleanNumber)?): ()
declare function getcallbackvalue(object: Instance, property: string): AnyFunction
declare function gethui(): Instance
declare function getinstances(): { Instance }
declare function getnilinstances(): { Instance }
declare function isscriptable(object: Instance, property: string): boolean
declare function setrbxclipboard(data: string): boolean
--#endregion

--#region Metatable
declare function getrawmetatable(object: any): AnyTable?
declare function isreadonly(table: AnyTable): boolean
declare function setrawmetatable<T>(object: T, metatable: AnyTable): T
declare function setreadonly(table: AnyTable, state: boolean): ()
--#endregion

--#region Miscellaneous
type Request = {
    Url: string,
    Method: string,
    Body: string?,
    Headers: { [string]: any }?,
    Cookies: { [string]: any }?,
}
type Response = {
    Body: string,
    StatusCode: number,
    StatusMessage: string,
    Success: boolean,
    Headers: { [string]: any },
}
type ExtraDataModel = {
    HttpGet: (self: typeof(game), url: string, synchronous: boolean?, httpRequestType: typeof(Enum.HttpRequestType)?, doNotAllowDiabolicalMode: boolean?) -> string,
}
type ExtraWorkspace = {
    Map: any,
    Enemies: any,
    SeaBeasts: any,
    Boats: any,
    NPCs: any,
    ChestModels: any,
    Flower1: any,
    Flower2: any,
    _WorldOrigin: any,
}
type Instance = {
    PrimaryPart: any,
}
declare workspace: typeof(workspace) & ExtraWorkspace
declare function identifyexecutor(): (string, string)
declare function isnetworkowner(part: BasePart): boolean
declare function request(options: Request): Response

declare function setclipboard(text: string): ()
declare function setfpscap(fps: number): ()
declare game: typeof(game) & ExtraDataModel
--#endregion

--#region Reflection
declare function gethiddenproperty(instance: Instance, property_name: string): (any, boolean)
declare function getthreadidentity(): number
declare function sethiddenproperty(instance: Instance, property_name: string, property_value: any): boolean
declare function setscriptable(object: Instance, property: string, state: boolean): boolean?
declare function setthreadidentity(id: number): ()
--#endregion

--#region Scripts
declare function getcallingscript(): GenericScript?
declare function getloadedmodules(excludeCore: boolean?): { ModuleScript }
declare function getrunningscripts(): { GenericScript }
declare function getscriptbytecode(script: GenericScript): string?
declare function getscriptclosure(script: GenericScript): AnyFunction?
declare function getscripthash(script: GenericScript): string?
declare function getscripts(): { GenericScript }
declare function getsenv(script: GenericScript): { [any]: any }
declare function loadstring<A...>(src: string, chunkname: string?): (((A...) -> any) | nil, string?)
declare function getscriptfromthread(Thread: thread): GenericScript?
--#endregion

--#region Signals
declare extern type Connection with
    Enabled: boolean
    ForeignState: boolean
    LuaConnection: boolean
    Function: AnyFunction?
    Thread: thread?
    function Fire(self, ...: any): ()
    function Defer(self, ...: any): ()
    function Disconnect(self): ()
    function Disable(self): ()
    function Enable(self): ()
end
declare function firesignal<T...>(signal: RBXScriptSignal<T...>, ...: T...): ()
declare function getconnections<T...>(signal: RBXScriptSignal<T...>): { Connection }
declare function lz4compress(data: string): string
declare function lz4decompress(data: string, size: number): string
declare function messagebox(text: string, caption: string, flags: number): number
declare function queue_on_teleport(code: string): ()
declare function replicatesignal<T...>(signal: RBXScriptSignal<T...>, ...: T...): ()
--#endregion

--#region WebSocket
type WebSocketConnection = {
    OnMessage: RBXScriptSignal<string>,
    OnClose: RBXScriptSignal<()>,
    Send: (self: WebSocketConnection, message: string) -> (),
    Close: (self: WebSocketConnection) -> (),
}
type WebSocket = {
    connect: (url: string) -> WebSocketConnection
}
declare WebSocket: WebSocket
--#endregion
--#region Fluent Renewed
-- https://github.com/ActualMasterOogway/Fluent-Renewed (Library v1.0.5)
-- Cách dùng:
--   local Fluent = loadstring(game:HttpGet("https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau"))() :: FluentLibrary
--   local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/SaveManager.luau"))() :: FluentSaveManager
--   local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/InterfaceManager.luau"))() :: FluentInterfaceManager

export type FluentSignal<T...> = {
    Connect: (self: FluentSignal<T...>, callback: (T...) -> ()) -> any,
    Once: (self: FluentSignal<T...>, callback: (T...) -> ()) -> any,
    Wait: (self: FluentSignal<T...>) -> T...,
    Fire: (self: FluentSignal<T...>, T...) -> (),
    Destroy: (self: FluentSignal<T...>) -> (),
}

export type FluentIcon = {
    Image: string,
    ImageRectSize: Vector2,
    ImageRectOffset: Vector2,
}

export type FluentThemeName =
    "Abyss" | "Adapta Nokto" | "Ambiance" | "Amethyst Dark" | "Amethyst" | "Aqua" | "Arc Dark" |
    "Dark Typewriter" | "Dark" | "Darker" | "DuoTone Dark Earth" | "DuoTone Dark Forest" |
    "DuoTone Dark Sea" | "DuoTone Dark Sky" | "DuoTone Dark Space" | "Elementary" |
    "GitHub Dark Colorblind" | "GitHub Dark Default" | "GitHub Dark Dimmed" | "GitHub Dark High Contrast" |
    "GitHub Dark" | "GitHub Light Colorblind" | "GitHub Light Default" | "GitHub Light High Contrast" |
    "GitHub Light" | "Kimbie Dark" | "Light" | "Monokai Classic" | "Monokai Dimmed" | "Monokai Vibrant" |
    "Monokai" | "Quiet Light" | "Rose" | "Solarized Dark" | "Solarized Light" | "Tomorrow Night Blue" |
    "Typewriter" | "United GNOME" | "United Ubuntu" | "VS Dark" | "VS Light" | "VSC Dark High Contrast" |
    "VSC Dark Modern" | "VSC Dark+" | "VSC Light High Contrast" | "VSC Light Modern" | "VSC Light+" |
    "VSC Red" | "Viow Arabian Mix" | "Viow Arabian" | "Viow Darker" | "Viow Flat" | "Viow Light" |
    "Viow Mars" | "Viow Neon" | "Vynixu" | "Yaru Dark" | "Yaru"

export type FluentAlignment = "Left" | "Middle" | "Center" | "Right" | Enum.TextXAlignment
export type FluentKeybindMode = "Always" | "Toggle" | "Hold"

-- #region Config types
export type FluentWindowConfig = {
    Title: string?,
    SubTitle: string?,
    TabWidth: number?,
    Size: UDim2?,
    MinSize: Vector2?,
    Resize: boolean?,
    Acrylic: boolean?,
    Theme: (FluentThemeName | string)?,
    MinimizeKey: (Enum.KeyCode | string)?,
    Mobile: {
        GetIcon: (IsMinimized: boolean) -> FluentIcon,
        Size: UDim2,
    }?,
}

export type FluentTabConfig = {
    Title: string,
    Icon: string?,
}

export type FluentNotifyConfig = {
    Title: string?,
    Content: string?,
    SubContent: string?,
    Duration: number?,
    Buttons: { { Title: string, Callback: (() -> ())? } }?,
    Sound: { SoundId: string?, Volume: number?, [string]: any }?,
}

export type FluentDialogConfig = {
    Title: string,
    Content: string,
    Buttons: { { Title: string, Callback: (() -> ())? } },
    Yield: boolean?,
}

export type FluentParagraphConfig = {
    Title: string,
    Content: string?,
    TitleAlignment: FluentAlignment?,
    ContentAlignment: FluentAlignment?,
    Callback: ((Value: string) -> ())?,
}

export type FluentButtonConfig = {
    Title: string,
    Description: string?,
    Callback: (() -> ())?,
}

export type FluentToggleConfig = {
    Title: string,
    Description: string?,
    Default: boolean?,
    Value: boolean?,
    Callback: ((Value: boolean) -> ())?,
}

export type FluentSliderConfig = {
    Title: string?,
    Description: string?,
    Default: number?,
    Min: number?,
    Max: number,
    Rounding: number?,
    Callback: ((Value: number, OldValue: number) -> ())?,
}

export type FluentDropdownConfig = {
    Title: string,
    Description: string?,
    Values: { any },
    Default: any?,
    Value: any?,
    Multi: boolean?,
    AllowNull: boolean?,
    AutoDeselect: boolean?,
    Searchable: boolean?,
    FocusSearch: boolean?,
    SearchPlaceholder: string?,
    Displayer: ((Value: any) -> string)?,
    Callback: ((Value: any) -> ())?,
}

export type FluentColorpickerConfig = {
    Title: string,
    Description: string?,
    Default: Color3,
    Value: Color3?,
    Transparency: number?,
    UpdateOnChange: boolean?,
    UpdateWhileSliding: boolean?,
    Callback: ((Value: Color3) -> ())?,
}

export type FluentKeybindConfig = {
    Title: string?,
    Description: string?,
    Mode: FluentKeybindMode?,
    Default: (Enum.KeyCode | Enum.UserInputType | string)?,
    Value: (Enum.KeyCode | Enum.UserInputType | string)?,
    Callback: ((Value: boolean) -> ())?,
    ChangedCallback: ((New: Enum.KeyCode | Enum.UserInputType | string) -> ())?,
}

export type FluentInputConfig = {
    Title: string,
    Description: string?,
    Default: string?,
    Value: string?,
    Placeholder: string?,
    Numeric: boolean?,
    Finished: boolean?,
    MaxLength: number?,
    ClearOnFocusLost: boolean?,
    Callback: ((Value: string) -> ())?,
}
-- #endregion

-- #region Element objects
export type FluentElementBase = {
    Type: string,
    Instance: any,
    Destroy: (self: any) -> (),
}

export type FluentParagraph = FluentElementBase & {
    Value: string,
    Callback: (Value: string) -> (),
    Changed: ((Value: string) -> ())?,
    SetValue: (self: FluentParagraph, Value: string?) -> (),
    SetContent: (self: FluentParagraph, Value: string?) -> (),
    OnChanged: (self: FluentParagraph, Func: (Value: string) -> ()) -> (),
}

export type FluentButton = FluentElementBase

export type FluentKeybind = FluentElementBase & {
    Value: Enum.KeyCode | Enum.UserInputType | string,
    Toggled: boolean,
    Mode: FluentKeybindMode,
    Callback: (Value: boolean) -> (),
    ChangedCallback: (New: any) -> (),
    Clicked: (() -> ())?,
    Changed: ((Value: any) -> ())?,
    GetState: (self: FluentKeybind) -> boolean,
    SetValue: (self: FluentKeybind, Key: (Enum.KeyCode | Enum.UserInputType | string)?, Mode: FluentKeybindMode?) -> (),
    OnClick: (self: FluentKeybind, Callback: () -> ()) -> (),
    OnChanged: (self: FluentKeybind, Callback: (Value: any) -> ()) -> (),
    DoClick: (self: FluentKeybind) -> (),
}

export type FluentToggle = FluentElementBase & {
    Value: boolean,
    Callback: (Value: boolean) -> (),
    Changed: ((Value: boolean) -> ())?,
    -- Toggle có thể gắn keybind: Toggle:Keybind(Idx, Config)
    Keybind: (self: FluentToggle, Idx: string, Config: FluentKeybindConfig) -> FluentKeybind,
    SetValue: (self: FluentToggle, Value: boolean) -> (),
    OnChanged: (self: FluentToggle, Func: (Value: boolean) -> ()) -> (),
}

export type FluentSlider = FluentElementBase & {
    Value: number,
    Min: number,
    Max: number,
    Rounding: number,
    Callback: (Value: number, OldValue: number) -> (),
    Changed: ((Value: number, OldValue: number) -> ())?,
    SetValue: (self: FluentSlider, Value: number) -> (),
    OnChanged: (self: FluentSlider, Func: (Value: number, OldValue: number) -> ()) -> (),
}

export type FluentDropdown = FluentElementBase & {
    Value: any,
    Values: { any },
    Multi: boolean,
    AutoDeselect: boolean,
    Searchable: boolean,
    FocusSearch: boolean,
    SearchPlaceholder: string,
    Opened: boolean,
    Callback: (Value: any) -> (),
    Changed: ((Value: any) -> ())?,
    Open: (self: FluentDropdown) -> (),
    Close: (self: FluentDropdown) -> (),
    Display: (self: FluentDropdown) -> (),
    GetActiveValues: (self: FluentDropdown) -> number | { any },
    BuildDropdownList: (self: FluentDropdown) -> (),
    SetValues: (self: FluentDropdown, NewValues: { any }?) -> (),
    -- Multi = false: giá trị đơn; Multi = true: { [giá_trị]: boolean }
    SetValue: (self: FluentDropdown, Value: any) -> (),
    OnChanged: (self: FluentDropdown, Func: (Value: any) -> ()) -> (),
}

export type FluentColorpicker = FluentElementBase & {
    Value: Color3,
    Transparency: number,
    Hue: number,
    Sat: number,
    Vib: number,
    UpdateOnChange: boolean,
    Callback: (Value: Color3) -> (),
    Changed: ((Value: Color3) -> ())?,
    SetHSVFromRGB: (self: FluentColorpicker, Color: Color3) -> (),
    Display: (self: FluentColorpicker) -> (),
    SetValue: (self: FluentColorpicker, HSV: { number }, Transparency: number?) -> (),
    SetValueRGB: (self: FluentColorpicker, Color: Color3, Transparency: number?) -> (),
    OnChanged: (self: FluentColorpicker, Func: (Value: Color3) -> ()) -> (),
}

export type FluentInput = FluentElementBase & {
    Value: string,
    Numeric: boolean,
    Finished: boolean,
    ClearOnFocusLost: boolean,
    Callback: (Value: string) -> (),
    Changed: ((Value: string) -> ())?,
    SetValue: (self: FluentInput, Text: string) -> (),
    OnChanged: (self: FluentInput, Func: (Value: string) -> ()) -> (),
}

export type FluentOption =
    FluentParagraph | FluentToggle | FluentSlider | FluentDropdown |
    FluentColorpicker | FluentKeybind | FluentInput
-- #endregion

-- #region Container (Tab / Section dùng chung các hàm tạo element)
export type FluentElementContainer = {
    Type: string,
    Container: Frame,
    ScrollFrame: ScrollingFrame,

    -- Create*/Add*/tên-trần đều là alias của nhau
    CreateParagraph: (self: FluentElementContainer, Idx: string, Config: FluentParagraphConfig) -> FluentParagraph,
    AddParagraph: (self: FluentElementContainer, Idx: string, Config: FluentParagraphConfig) -> FluentParagraph,
    Paragraph: (self: FluentElementContainer, Idx: string, Config: FluentParagraphConfig) -> FluentParagraph,

    CreateButton: (self: FluentElementContainer, Config: FluentButtonConfig) -> FluentButton,
    AddButton: (self: FluentElementContainer, Config: FluentButtonConfig) -> FluentButton,
    Button: (self: FluentElementContainer, Config: FluentButtonConfig) -> FluentButton,

    CreateToggle: (self: FluentElementContainer, Idx: string, Config: FluentToggleConfig) -> FluentToggle,
    AddToggle: (self: FluentElementContainer, Idx: string, Config: FluentToggleConfig) -> FluentToggle,
    Toggle: (self: FluentElementContainer, Idx: string, Config: FluentToggleConfig) -> FluentToggle,

    CreateSlider: (self: FluentElementContainer, Idx: string, Config: FluentSliderConfig) -> FluentSlider,
    AddSlider: (self: FluentElementContainer, Idx: string, Config: FluentSliderConfig) -> FluentSlider,
    Slider: (self: FluentElementContainer, Idx: string, Config: FluentSliderConfig) -> FluentSlider,

    CreateDropdown: (self: FluentElementContainer, Idx: string, Config: FluentDropdownConfig) -> FluentDropdown,
    AddDropdown: (self: FluentElementContainer, Idx: string, Config: FluentDropdownConfig) -> FluentDropdown,
    Dropdown: (self: FluentElementContainer, Idx: string, Config: FluentDropdownConfig) -> FluentDropdown,

    CreateColorpicker: (self: FluentElementContainer, Idx: string, Config: FluentColorpickerConfig) -> FluentColorpicker,
    AddColorpicker: (self: FluentElementContainer, Idx: string, Config: FluentColorpickerConfig) -> FluentColorpicker,
    Colorpicker: (self: FluentElementContainer, Idx: string, Config: FluentColorpickerConfig) -> FluentColorpicker,

    CreateKeybind: (self: FluentElementContainer, Idx: string, Config: FluentKeybindConfig) -> FluentKeybind,
    AddKeybind: (self: FluentElementContainer, Idx: string, Config: FluentKeybindConfig) -> FluentKeybind,
    Keybind: (self: FluentElementContainer, Idx: string, Config: FluentKeybindConfig) -> FluentKeybind,

    CreateInput: (self: FluentElementContainer, Idx: string, Config: FluentInputConfig) -> FluentInput,
    AddInput: (self: FluentElementContainer, Idx: string, Config: FluentInputConfig) -> FluentInput,
    Input: (self: FluentElementContainer, Idx: string, Config: FluentInputConfig) -> FluentInput,
}

export type FluentSection = FluentElementContainer

export type FluentTab = FluentElementContainer & {
    Selected: boolean,
    Frame: TextButton,
    ContainerFrame: ScrollingFrame,
    CreateSection: (self: FluentTab, Title: string) -> FluentSection,
    AddSection: (self: FluentTab, Title: string) -> FluentSection,
    Section: (self: FluentTab, Title: string) -> FluentSection,
}
-- #endregion

export type FluentDialog = {
    Closed: FluentSignal<()>,
    Root: CanvasGroup,
    Title: TextLabel,
    Open: (self: FluentDialog) -> (),
    Close: (self: FluentDialog) -> (),
    Button: (self: FluentDialog, Title: string, Callback: (() -> ())?) -> (),
}

export type FluentNotification = {
    Closed: boolean,
    Open: (self: FluentNotification) -> (),
    Close: (self: FluentNotification) -> (),
}

export type FluentWindow = {
    Minimized: boolean,
    Maximized: boolean,
    Size: UDim2,
    MinSize: Vector2,
    Position: UDim2,
    TabWidth: number,
    Root: Frame,
    TabHolder: ScrollingFrame,
    TitleBar: any,
    AcrylicPaint: any,

    OnMinimized: FluentSignal<number, boolean>,
    PostMinimized: FluentSignal<number, boolean>,
    OnMaximized: FluentSignal<number>,
    PostMaximized: FluentSignal<number>,

    Minimize: (self: FluentWindow) -> (),
    Maximize: (Value: boolean, NoPos: boolean?, Instant: boolean?) -> (),
    Destroy: (self: FluentWindow) -> (),
    Dialog: (self: FluentWindow, Config: FluentDialogConfig) -> FluentDialog,

    CreateTab: (self: FluentWindow, Config: FluentTabConfig) -> FluentTab,
    AddTab: (self: FluentWindow, Config: FluentTabConfig) -> FluentTab,
    Tab: (self: FluentWindow, Config: FluentTabConfig) -> FluentTab,
    SelectTab: (self: FluentWindow, Tab: number | FluentTab) -> (),
}

export type FluentUtilities = {
    Themes: any,
    Shared: { [any]: any },
    Creator: any,
    Icons: { [string]: FluentIcon },
    Resize: (self: FluentUtilities, X: number, Y: number) -> (number, number),
    Truncate: (self: FluentUtilities, number: number, decimals: number, round: boolean?) -> number,
    Round: (self: FluentUtilities, Number: number, Factor: number) -> number,
    GetIcon: (self: FluentUtilities, Name: string) -> FluentIcon?,
    Prettify: (self: FluentUtilities, ToPrettify: any) -> string | number,
    Clone: <T>(self: FluentUtilities, ToClone: T) -> (T, boolean),
    GetOS: (self: FluentUtilities) -> "Windows" | "macOS" | "Xbox" | "PlayStation" | "Console" | "MetaHorizon" | "Mobile" | "Unknown",
}

export type FluentLibrary = {
    Version: string,
    Options: { [string]: any }, -- ép kiểu khi dùng: Options.MyToggle :: FluentToggle
    OpenFrames: { any },
    Themes: { FluentThemeName },
    Theme: FluentThemeName | string,
    MinimizeKey: Enum.KeyCode | string,
    Acrylic: boolean,
    UseAcrylic: boolean,
    Transparency: boolean,
    Unloaded: boolean,
    Loaded: boolean,
    DialogOpen: boolean,

    CreatedWindow: FluentWindow?,
    WindowFrame: Frame?,
    GUI: ScreenGui,
    UIContainer: Instance,
    Utilities: FluentUtilities,
    Connections: { any },
    Elements: any,

    OnUnload: FluentSignal<number>,
    PostUnload: FluentSignal<number>,
    ThemeChanged: FluentSignal<string>,

    CreateWindow: (self: FluentLibrary, Config: FluentWindowConfig) -> FluentWindow,
    AddWindow: (self: FluentLibrary, Config: FluentWindowConfig) -> FluentWindow,
    Window: (self: FluentLibrary, Config: FluentWindowConfig) -> FluentWindow,

    Notify: (self: FluentLibrary, Config: FluentNotifyConfig) -> FluentNotification,
    SetTheme: (self: FluentLibrary, Name: FluentThemeName | string) -> (),
    ToggleAcrylic: (self: FluentLibrary, Value: boolean) -> (),
    ToggleTransparency: (self: FluentLibrary, Value: boolean) -> (),
    SafeCallback: (self: FluentLibrary, Function: (...any) -> (), ...any) -> (),
    Destroy: (self: FluentLibrary) -> (),
}

-- #region Addons
export type FluentSaveManager = {
    Folder: string,
    Ignore: { [string]: boolean },
    Library: FluentLibrary,
    Options: { [string]: any },
    SetLibrary: (self: FluentSaveManager, library: FluentLibrary) -> (),
    SetFolder: (self: FluentSaveManager, folder: string) -> (),
    SetIgnoreIndexes: (self: FluentSaveManager, list: { string }) -> (),
    IgnoreThemeSettings: (self: FluentSaveManager) -> (),
    BuildFolderTree: (self: FluentSaveManager) -> (),
    RefreshConfigList: (self: FluentSaveManager) -> (),
    Save: (self: FluentSaveManager, name: string) -> (boolean, string?),
    Load: (self: FluentSaveManager, name: string) -> (boolean, string?),
    LoadAutoloadConfig: (self: FluentSaveManager) -> (),
    BuildConfigSection: (self: FluentSaveManager, tab: FluentTab) -> (),
}

export type FluentInterfaceManager = {
    Folder: string,
    Settings: { Theme: string, Acrylic: boolean, Transparency: boolean, MenuKeybind: string },
    SetLibrary: (self: FluentInterfaceManager, library: FluentLibrary) -> (),
    SetFolder: (self: FluentInterfaceManager, folder: string) -> (),
    BuildFolderTree: (self: FluentInterfaceManager) -> (),
    SaveSettings: (self: FluentInterfaceManager) -> (),
    LoadSettings: (self: FluentInterfaceManager) -> (),
    BuildInterfaceSection: (self: FluentInterfaceManager, tab: FluentTab) -> (),
}
-- #endregion
--#endregion