class_name ProfileStatsPanel
extends Control

@onready var lifetime: ProfileStatCard = $Lifetime
@onready var runs: ProfileStatCard = $Runs
@onready var best_run: ProfileStatCard = $BestRun
@onready var best_time: ProfileStatCard = $BestTime
@onready var captains: ProfileStatCard = $Captains


func set_values(
	lifetime_value: int,
	runs_value: int,
	best_run_value: int,
	best_time_value: String,
	captain_value: int
) -> void:
	lifetime.set_content(
		"LIFETIME", str(lifetime_value), "CONFIRMED ELIMS",
		Color(0.87, 0.32, 0.12, 1.0)
	)
	runs.set_content(
		"DEPLOYMENTS", str(runs_value), "ARENA ENTRIES",
		Color(0.35, 0.63, 0.72, 1.0)
	)
	best_run.set_content(
		"PEAK RUN", str(best_run_value), "KILLS / RUN",
		Color(0.93, 0.65, 0.22, 1.0)
	)
	best_time.set_content(
		"ENDURANCE", best_time_value, "LONGEST STAND",
		Color(0.54, 0.68, 0.73, 1.0)
	)
	captains.set_content(
		"CAPTAINS", str(captain_value), "ELITE TARGETS",
		Color(0.77, 0.24, 0.12, 1.0)
	)
