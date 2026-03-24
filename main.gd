extends Control

## The template scene used for each slide
@export var slide_template: PackedScene = preload("res://scenes/slide_template.tscn")
## Path to the text file containing BBCode content separated by ---
@export var slides_file: String = "res://slides.txt"

@onready var slides_container: Control = $SlidesContainer

var current_slide_index: int = 0
var slides: Array[Control] = []

func _ready() -> void:
	load_slides()
	if slides.is_empty():
		printerr("No slides loaded!")
		return
	show_slide(0)

func load_slides() -> void:
	if not FileAccess.file_exists(slides_file):
		printerr("Slides file not found: ", slides_file)
		return

	var file = FileAccess.open(slides_file, FileAccess.READ)
	var content = file.get_as_text()
	file.close()

	# Split content by --- and strip whitespace from each part
	var slide_contents = content.split("\n---\n", false)
	
	# Clear existing slides if any
	for child in slides_container.get_children():
		child.queue_free()
	slides.clear()

	for slide_text in slide_contents:
		var slide_instance = slide_template.instantiate()
		
		# Find the RichTextLabel to set content
		# We search recursively in case the hierarchy changes slightly
		var slot = slide_instance.find_child("DefaultSlot", true, false)
		if slot and slot is RichTextLabel:
			slot.text = slide_text.strip_edges()
		else:
			printerr("Warning: Could not find RichTextLabel 'DefaultSlot' in template")
		
		slide_instance.visible = false
		slides_container.add_child(slide_instance)
		slides.append(slide_instance)

func show_slide(index: int) -> void:
	if index < 0 or index >= slides.size():
		return
	
	# Hide previous slide
	if current_slide_index < slides.size():
		slides[current_slide_index].visible = false
	
	current_slide_index = index
	slides[current_slide_index].visible = true
	
	# Update window title or UI if needed
	get_window().title = "Slide %d / %d" % [current_slide_index + 1, slides.size()]

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_right") or event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_select"):
		if current_slide_index < slides.size() - 1:
			show_slide(current_slide_index + 1)
	elif event.is_action_pressed("ui_left"):
		if current_slide_index > 0:
			show_slide(current_slide_index - 1)
	elif event.is_action_pressed("ui_cancel"):
		get_tree().quit()
	elif event.is_action_pressed("ui_home"):
		show_slide(0)
	elif event.is_action_pressed("ui_end"):
		show_slide(slides.size() - 1)
