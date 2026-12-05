class_name Territory
extends Node2D

const MAX_UNITS: int = 6
const VILLAGE_ADDITION: int = 2
const HIGHLIGHT_PRIMARY = Color.WHITE
const HIGHLIGHT_SECONDARY = Color.BLACK
const HIGHLIGHT_TERTIARY = Color.BLUE_VIOLET


const HIGHLIGHT_COLOR = {
	global_enums.SELECTED.NONE: HIGHLIGHT_PRIMARY,
	global_enums.SELECTED.PRIMARY: HIGHLIGHT_PRIMARY,
	global_enums.SELECTED.SECONDARY: HIGHLIGHT_SECONDARY,
	global_enums.SELECTED.TERTIARY: HIGHLIGHT_TERTIARY
}

var _color: Color

@onready var shape = %shape
@onready var unitShape: Unit = %unit
@onready var highlightGroup: Node2D = %highlight
@onready var highlightShape: Node2D = %highlightShape
@onready var hoverShape: Node2D = %hover

@export var units: int:
	set(value):
		units = value
		unitShape.count = value
		
@export var defaultLoyalty: global_enums.LOYALTIES
@export var tower: bool = false
@export var village: bool = false
@export var adjacentTerritories: Array[Territory] = []

var curLoyalty: global_enums.LOYALTIES:
	set(value): 
		curLoyalty = value
		shape.color = Utilites.get_loyalty_color(curLoyalty)

var maxUnits: int:
	get: return MAX_UNITS + VILLAGE_ADDITION if village else MAX_UNITS
	
var selected: global_enums.SELECTED = global_enums.SELECTED.NONE:
	set(value):
		selected = value;
		highlight(selected)
		hoverShape.visible = false

var active: bool = true

func _ready() -> void:
	curLoyalty = defaultLoyalty
	SignalBus.highlightAdjacent.connect(onHighlightAdjacent)
	SignalBus.highlightTerritory.connect(highlightTerritory)
	SignalBus.selectTerritory.connect(onSelect)

func highlight(s: global_enums.SELECTED) -> void:
	match s:
		global_enums.SELECTED.NONE:
			highlightGroup.visible = false
		global_enums.SELECTED.PRIMARY:
			highlightGroup.visible = true
		global_enums.SELECTED.SECONDARY:
			highlightGroup.visible = true
		global_enums.SELECTED.TERTIARY:
			pass
	highlightShape.color = HIGHLIGHT_COLOR[selected]


func highlightTerritory(territory: Territory, highlight: bool):
	if territory == self: highlight(global_enums.SELECTED.NONE if highlight else global_enums.SELECTED.PRIMARY)

func onHighlightAdjacent(territory: Territory, highlight: bool):
	if territory == self:
		for t in adjacentTerritories:
			t.highlight(global_enums.SELECTED.NONE if highlight else global_enums.SELECTED.SECONDARY)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if Input.is_action_just_pressed('mouse_click_primary'):
			var s: global_enums.SELECTED
			match selected:
				global_enums.SELECTED.NONE:
					s = global_enums.SELECTED.PRIMARY
				global_enums.SELECTED.PRIMARY:
					s = global_enums.SELECTED.NONE
				global_enums.SELECTED.SECONDARY:
					s = global_enums.SELECTED.TERTIARY
				global_enums.SELECTED.TERTIARY:
					s = global_enums.SELECTED.SECONDARY
					
			select(s)
			#SignalBus.selectTerritory.emit(self, s)
			#units = units + 1
		#elif Input.is_action_just_pressed('mouse_click_secondary'):
			#units = units - 1
			
func select(s: global_enums.SELECTED):
	if s != selected:
		selected = s
		SignalBus.selectTerritory.emit(self, s)
		if s == global_enums.SELECTED.PRIMARY:
			for t in adjacentTerritories:
				# causing race condition
				t.select(global_enums.SELECTED.SECONDARY)
	
func onSelect(territory: Territory, s: global_enums.SELECTED):
	if territory != self:
		if selected == s:
			if s == global_enums.SELECTED.PRIMARY:
				selected = global_enums.SELECTED.NONE
			elif s == global_enums.SELECTED.TERTIARY:
				selected = global_enums.SELECTED.SECONDARY
		elif s == global_enums.SELECTED.PRIMARY || s == global_enums.SELECTED.NONE:
			selected = global_enums.SELECTED.NONE


func _on_area_2d_mouse_entered() -> void:
	if active: hoverShape.visible = true

func _on_area_2d_mouse_exited() -> void:
	if active: hoverShape.visible = false
