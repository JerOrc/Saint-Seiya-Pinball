@tool
extends EditorPlugin


func _enter_tree() -> void:
  add_custom_type("Score Label", "Label", preload("ScoreLabel.gd"), preload("Label.svg"))


func _exit_tree() -> void:
  remove_custom_type("Score Label")
