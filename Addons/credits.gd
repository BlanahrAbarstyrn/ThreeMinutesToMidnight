extends Control

@export var scroll_speed: float = 50.0
@export var main_menu_scene: String = "uid://o4f0m5xhvdc1" # Pfad zu deiner Hauptszene

@onready var credits_container = $CreditsContainer

# Hier kannst du ganz einfach neue Zeilen hinzufügen!
var credits_data = [
	{"role": "", "name": "THANK YOU FOR PLAYING"},
	{"role": "", "name": ""},
	{"role": "Main Developer", "name": "Lori Stalter"},
	{"role": "", "name": ""},
	{"role": "Fireworks Show Assets", "name": "AeryPear"},
	{"role": "", "name": ""},
	{"role": "Tile and Asset Kits", "name": "Kenny Vleugels"},
	{"role": "", "name": ""},
	{"role": "Cosmic Time - Magic Effect", "name": "Cethiel"},
	{"role": "", "name": ""},
	{"role": "Some Random Space Stuff", "name": "KingCreator11"},
	{"role": "", "name": ""},
	{"role": "Homing Seagul", "name": "Lori Stalter"},
	{"role": "", "name": ""},
	{"role": "Cannon Shot", "name": "Universfied"},
	{"role": "Cargo Ship Horn", "name": "Universfied"},
	{"role": "Crowd Shocked", "name": "Universfied"},
	{"role": "Cheering Crowd", "name": "Universfied"},
	{"role": "Old Clock Ticking", "name": "Universfied"},
	{"role": "", "name": ""},
	{"role": "Cricket Ambience", "name": "farshad_hamzavi"},
	{"role": "", "name": ""},
	{"role": "River Water", "name": "loswin23"},
	{"role": "", "name": ""},
	{"role": "Water Splashes From A Ferry", "name": "freesound_community"},
	{"role": "Weak Clapping", "name": "freesound_community"},
	{"role": "", "name": ""},
	{"role": "Seagull Sound Effect", "name": "u_up4clmd95a"},
	{"role": "", "name": ""},
	{"role": "Large Underwater Explosion", "name": "daviddumaisaudio"},
	{"role": "", "name": ""},
	{"role": "Wood Smash", "name": "floraphonic"},
	{"role": "Arcade UI", "name": "floraphonic"},
	{"role": "", "name": ""},
	{"role": "Wooden Ship Interior Ambience", "name": "joelfazhari"},
	{"role": "", "name": ""},
	{"role": "Ticking", "name": "alexgrohl"},
	{"role": "", "name": ""},
	{"role": "Crowd Cheers Sound", "name": "storegraphic"},
	{"role": "", "name": ""},
	{"role": "Crowd Booing", "name": "dragon-studio"},
	{"role": "", "name": ""},
	{"role": "Auld Lang Syne", "name": "AudioBay_BGM"},
	{"role": "", "name": ""},
	{"role": "", "name": ""},
	{"role": "", "name": "Made for"},
	{"role": "", "name": "One Month - One Game #4 Game Jam"},
	{"role": "", "name": ""},
	{"role": "", "name": "- End -"}
]

func _ready() -> void:
	# Erstelle die Labels automatisch aus den Daten
	for entry in credits_data:
		if entry["role"] != "":
			var role_label = Label.new()
			role_label.text = entry["role"]
			role_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			role_label.add_theme_color_override("font_color", Color.GRAY)
			credits_container.add_child(role_label)
		
		var name_label = Label.new()
		name_label.text = entry["name"]
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_label.add_theme_font_size_override("font_size", 32)
		credits_container.add_child(name_label)
		
		# Kleiner Abstandshalter
		var spacer = Control.new()
		spacer.custom_minimum_size.y = 20
		credits_container.add_child(spacer)
	
	# Startposition unterhalb des Bildschirms
	credits_container.position.y = get_viewport_rect().size.y

func _process(delta: float) -> void:
	# Bewege den Container nach oben
	credits_container.position.y -= scroll_speed * delta
	
	# Wenn die Credits fertig sind (oder ESC gedrückt wird), zurück zum Spiel
	if credits_container.position.y + credits_container.size.y < 0 or Input.is_action_just_pressed("ui_cancel"):
		return_to_main_menu()

func return_to_main_menu() -> void:
	get_tree().change_scene_to_file(main_menu_scene)
