extends Node2D

@export var player_scene: PackedScene

func _ready() -> void:
	call_deferred("spawn_player")

func spawn_player() -> void:
	var player = player_scene.instantiate()
	add_child(player)
	
	if Global.target_door_id == "":
		player.global_position = Vector2(0, 0)
		return
		
	var doors = get_tree().get_nodes_in_group("Doors")
	for door in doors:
		if door.door_id == Global.target_door_id:
			var spawn_marker = door.get_node("SpawnPoint") 
			print(spawn_marker.global_position)
			print(spawn_marker.global_position)
			if spawn_marker:
				player.global_position = spawn_marker.global_position
			break
