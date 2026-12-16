class_name PhaseNotification
extends Control

@onready var color_rect: ColorRect = $ColorRect
@onready var phase_one_label: Label = $PhaseOneLabel
@onready var phase_two_label: Label = $PhaseTwoLabel
@onready var phase_three_label: Label = $PhaseThreeLabel
@onready var end_phase_three_label: Label = $EndPhaseThreeLabel

@onready var boss_phase_label: Label = $BossPhaseLabel
@onready var end_boss_phase_label: Label = $EndBossPhaseLabel

@onready var show_phase_label: Label = $ShowPhaseLabel

@onready var notification_sound: AudioStreamPlayer = $NotificationSound

@onready var final_score_label: Label = $VBFinalScore/FinalScoreLabel
@onready var with_bonus_label: Label = $VBFinalScore/WithBonusLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reset()

func reset() -> void:
	color_rect.hide()
	phase_one_label.hide()
	phase_two_label.hide()
	phase_three_label.hide()
	end_phase_three_label.hide()
	boss_phase_label.hide()
	final_score_label.hide()
	with_bonus_label.hide()
	notification_sound.stop()
