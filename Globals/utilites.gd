extends Node

func get_loyalty_color(loyalty: global_enums.LOYALTIES) -> Color:
	return global_enums.LOYALTY_COLORS[loyalty]
