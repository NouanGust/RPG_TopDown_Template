extends Node2D

@export var player_scene: PackedScene

func _ready() -> void:
	call_deferred("spawn_player")

func spawn_player() -> void:
	var player = player_scene.instantiate()
	add_child(player)
	
	if Global.target_door_id == "":
		player.global_position = Vector2.ZERO
		return
		
	var doors = get_tree().get_nodes_in_group("Doors")
	for door in doors:
		if door.door_id == Global.target_door_id:
			var spawn_marker = door.get_node("SpawnPoint") 
			if spawn_marker: 
				player.global_position = spawn_marker.global_position
			else:
				push_error("SpawnPoint não encontrado dentro de " + door.name)
			break
