extends Node


var currentAction: ActionResource
var currentCountry: CountryResource
var positionIndex: int = 0
var currentPlayer: global_enums.PLAYER_LOYALTIES
var currentRound: int = 1

var selectedTerritory: Territory
#var selectedTerritorySecondary: Array[Territory]
var selectedTerritoryTeriary: Territory

func _ready() -> void:
	SignalBus.selectTerritory.connect(onSelectTerritory)


func onSelectTerritory(territory:Territory, selected: global_enums.SELECTED):
	match selected:
		global_enums.SELECTED.NONE:
			selectedTerritory = null
			selectedTerritoryTeriary = null
		global_enums.SELECTED.PRIMARY:
			selectedTerritory = territory
		global_enums.SELECTED.SECONDARY:
			selectedTerritoryTeriary = null
		global_enums.SELECTED.TERTIARY:
			selectedTerritoryTeriary = territory
	
