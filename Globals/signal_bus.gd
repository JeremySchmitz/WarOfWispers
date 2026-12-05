extends Node


signal highlightTerritory(loyalty: global_enums.LOYALTIES, highlight: bool)
signal highlightAdjacent(territory: Territory, highlight: bool)
signal activateTerritory(territory: Territory)

signal selectTerritory(territory: Territory, selected: global_enums.SELECTED)

signal confirmAction()
