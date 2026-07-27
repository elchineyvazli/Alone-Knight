class_name MainMenuStatsController
extends RefCounted

var presenter := MenuStatsPresenter.new()


func configure(stats: Control) -> void:
	presenter.configure(
		stats.get_node("Identity/Rank"),
		stats.get_node("Identity/Level"),
		stats.get_node("Identity/XPBar"),
		stats.get_node("Identity/XPText"),
		stats.get_node("Records/Lifetime"),
		stats.get_node("Records/BestRun"),
		stats.get_node("Records/BestTime"),
		stats.get_node("Records/Captains")
	)
	var refresh_callable := Callable(presenter, "refresh")
	if not GameSave.is_connected("save_changed", refresh_callable):
		GameSave.connect("save_changed", refresh_callable)


func refresh() -> void:
	presenter.refresh()