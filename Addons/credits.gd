extends Control

@export var scroll_speed: float = 50.0
@export var main_menu_scene: String = "uid://o4f0m5xhvdc1" # Pfad zu deiner Hauptszene

@onready var credits_container = $CreditsContainer

# Hier kannst du ganz einfach neue Zeilen hinzufügen!
var credits_data = [
	{"role": "", "url": "", "name": "THANK YOU FOR PLAYING"},
	{"role": "", "url": "", "name": "",},
	{"role": "Main Developer", "url": "https://github.com/BlanahrAbarstyrn", "name": "Lori Stalter"},
	{"role": "", "url": "", "name": "",},
	{"role": "Artist (Fireworks Show Assets)", "url": "", "name": "AeryPear"},
	{"role": "", "url": "", "name": "",},
	{"role": "Artist (Tile and Asset Kits)", "url": "https://kenney.nl/", "name": "Kenney Vleugels"},
	{"role": "", "url": "", "name": "",},
	{"role": "Artist (Cosmic Time - Magic Effect)", "url": "https://opengameart.org/content/cosmic-time-magic-effect", "name": "Cethiel"},
	{"role": "", "url": "", "name": "",},
	{"role": "Artist (Some Random Space Stuff)", "url": "https://opengameart.org/content/some-random-space-stuff", "name": "KingCreator11"},
	{"role": "", "url": "", "name": "",},
	{"role": "Artist (Homing Seagul)", "url": "", "name": "Lori Stalter"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/universfield-28281460/", "name": "Universfied"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/farshad_hamzavi-45259344/", "name": "Farshad Hamzavi"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/freesound_community-46691455/", "name": "freesound_community"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/u_up4clmd95a-47470658/", "name": "u_up4clmd95a"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/daviddumaisaudio-41768500/", "name": "David Dumais Audio"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/floraphonic-38928062/", "name": "floraphonic"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/joelfazhari-16466931/", "name": "Joel Fazhari"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/alexgrohl-25289918/", "name": "Alex Grohl"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/storegraphic-49061086/", "name": "storegraphic"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/dragon-studio-38165424/", "name": "DRAGON-STUDIO"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/audiobay_bgm-36414218/", "name": "AudioBay_BGM"},
	{"role": "", "url": "", "name": "",},
	{"role": "Foley Artist", "url": "https://pixabay.com/users/lesiakower-25701529/", "name": "Lesiakower"},
	{"role": "", "url": "", "name": "",},
	{"role": "", "url": "", "name": "",},
	{"role": "", "url": "", "name": "Made for"},
	{"role": "", "url": "", "name": "One Month - One Game #4 Game Jam"},
	{"role": "", "url": "https://itch.io/jam/one-month-one-game-4", "name": "",},
	{"role": "", "url": "", "name": "- End -"}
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
		
		# modified original template to add url entry
		if entry["url"] != "":
			var url_label = Label.new()
			url_label.text = entry["url"]
			url_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			url_label.add_theme_color_override("font_color", Color.GRAY)
			credits_container.add_child(url_label)
		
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
	#get_tree().change_scene_to_file(main_menu_scene)
	SceneTransition.load_title_screen()
