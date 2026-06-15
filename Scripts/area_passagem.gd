extends Area2D

@export_file("*.tscn") var next_scene_path: String 
@export var door_id: String = "porta_1" 
@export var target_door_id: String = "porta_2" 

func _on_body_entered(body: CharacterBody2D) -> void:
	if body.is_in_group("Player"):
		Global.target_door_id = target_door_id 
		get_tree().change_scene_to_file.call_deferred(next_scene_path)
