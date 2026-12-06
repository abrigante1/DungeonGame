@tool
class_name TerrainBitsOverlay
extends Node2D
## Draws the terrain center bit and peering bits of every painted cell
## on top of the parent TileMapLayer, in the 2D viewport.
##
## Usage: add as a direct child of a TileMapLayer and leave its transform at zero.
## Square tile shapes only.

## Which 3x3 slot of a cell each peering bit occupies (the center slot is the tile's own terrain).
const _SLOTS := {
	Vector2i(0, 0): TileSet.CELL_NEIGHBOR_TOP_LEFT_CORNER,
	Vector2i(1, 0): TileSet.CELL_NEIGHBOR_TOP_SIDE,
	Vector2i(2, 0): TileSet.CELL_NEIGHBOR_TOP_RIGHT_CORNER,
	Vector2i(0, 1): TileSet.CELL_NEIGHBOR_LEFT_SIDE,
	Vector2i(2, 1): TileSet.CELL_NEIGHBOR_RIGHT_SIDE,
	Vector2i(0, 2): TileSet.CELL_NEIGHBOR_BOTTOM_LEFT_CORNER,
	Vector2i(1, 2): TileSet.CELL_NEIGHBOR_BOTTOM_SIDE,
	Vector2i(2, 2): TileSet.CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER,
}

@export var show_overlay: bool = true:
	set(value):
		show_overlay = value
		queue_redraw()

## Hide the overlay when the game runs.
@export var editor_only: bool = true:
	set(value):
		editor_only = value
		queue_redraw()

## Alpha applied to the terrain colors defined in the TileSet.
@export_range(0.0, 1.0) var opacity: float = 0.5:
	set(value):
		opacity = value
		queue_redraw()

## Outline bits that have no terrain (-1), so you can tell "empty" from "not drawn".
@export var show_empty_bits: bool = true:
	set(value):
		show_empty_bits = value
		queue_redraw()

@export var empty_bit_color: Color = Color(1, 1, 1, 0.35):
	set(value):
		empty_bit_color = value
		queue_redraw()

@export var draw_cell_outline: bool = true:
	set(value):
		draw_cell_outline = value
		queue_redraw()

@export var cell_outline_color: Color = Color(0, 0, 0, 0.6):
	set(value):
		cell_outline_color = value
		queue_redraw()

## Gap in pixels between neighboring bit squares.
@export var bit_inset: float = 0.5:
	set(value):
		bit_inset = value
		queue_redraw()

var _layer: TileMapLayer


func _enter_tree() -> void:
	_layer = get_parent() as TileMapLayer
	if _layer == null:
		push_warning("TerrainBitsOverlay must be a direct child of a TileMapLayer.")
		return
	# Fires when cells are painted/erased AND when the assigned TileSet changes
	# (including peering bits edited in the TileSet editor).
	_layer.changed.connect(queue_redraw)
	queue_redraw()


func _exit_tree() -> void:
	if _layer != null and _layer.changed.is_connected(queue_redraw):
		_layer.changed.disconnect(queue_redraw)
	_layer = null


func _draw() -> void:
	if not show_overlay or _layer == null:
		return
	if editor_only and not Engine.is_editor_hint():
		return

	var tile_set := _layer.tile_set
	if tile_set == null or tile_set.tile_shape != TileSet.TILE_SHAPE_SQUARE:
		return

	# Draw in the layer's coordinate space even if this node was moved by accident.
	draw_set_transform_matrix(transform.affine_inverse())

	var cell_size := Vector2(tile_set.tile_size)
	var bit_size := cell_size / 3.0

	for coords in _layer.get_used_cells():
		var data := _layer.get_cell_tile_data(coords)
		if data == null or data.terrain_set < 0:
			continue  # Tile isn't part of any terrain set.

		var origin := _layer.map_to_local(coords) - cell_size * 0.5

		# Center slot: the terrain this tile belongs to.
		_draw_bit(origin + bit_size, bit_size, tile_set, data.terrain_set, data.terrain)

		# Outer slots: what this tile expects of each neighbor.
		for slot in _SLOTS:
			var neighbor: TileSet.CellNeighbor = _SLOTS[slot]
			# Match Corners skips sides; Match Sides skips corners.
			if not data.is_valid_terrain_peering_bit(neighbor):
				continue
			var terrain := data.get_terrain_peering_bit(neighbor)
			_draw_bit(origin + Vector2(slot) * bit_size, bit_size, tile_set, data.terrain_set, terrain)

		if draw_cell_outline:
			draw_rect(Rect2(origin, cell_size), cell_outline_color, false, 1.0)


func _draw_bit(pos: Vector2, size: Vector2, tile_set: TileSet, terrain_set: int, terrain: int) -> void:
	var rect := Rect2(pos, size).grow(-bit_inset)
	if terrain < 0:
		if show_empty_bits:
			draw_rect(rect, empty_bit_color, false, 1.0)
		return
	var color := tile_set.get_terrain_color(terrain_set, terrain)
	color.a = opacity
	draw_rect(rect, color, true)
