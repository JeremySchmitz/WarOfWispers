class_name Unit
extends Node2D

@onready var shape = %shape
@onready var label = %label

var count: int:
	set(value):
		count = value
		label.text = 'x' + str(value)
		if (count == 0): self.visible = false
		else: self.visible = true
