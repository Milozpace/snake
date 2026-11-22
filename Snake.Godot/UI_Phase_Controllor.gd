extends Control

@export var menu : Control;
@export var playing : Control;
@export var results : Control;

func _ready() -> void:
	if (menu == null or playing == null or results == null):
		push_error("UI 节点未绑定完整，请检查编辑器中的导出变量！");
		return;
	
	_on_main_phase_change("Menu")
	

#接收通知，控制页面显示。
func _on_main_phase_change(phase: String) -> void:
	menu.visible = phase == "Menu"
	playing.visible = phase == "InGame"
	results.visible = phase == "Results"
	
