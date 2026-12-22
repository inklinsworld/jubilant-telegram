extends Node2D

@export var borders: Rect2
@onready var tile_map_layer: TileMapLayer = $TileMapLayer

func _ready():
	generate_map()

func generate_map():
	for x in range(-200, 200):
		for y in range(-200, 200):
			tile_map_layer.set_cell(Vector2i(x,y), 0, Vector2i(0, 0))
	var walker = Walker.new(Vector2(19, 11), borders)
	var map = walker.walk(600, 12)
	walker.queue_free()
	for location in map:
		tile_map_layer.set_cell(location, 0, Vector2i(1, 0))
