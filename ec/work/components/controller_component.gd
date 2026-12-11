@abstract
class_name ControllerComponent
extends Node

signal lock_changed(is_locked: bool)

var _locks: Dictionary[StringName, bool] = {}
var _timed_locks: Dictionary[StringName, float] = {}

var is_locked: bool:
	get:
		return not _locks.is_empty() or not _timed_locks.is_empty()


func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	_tick_timed_locks(delta)
	update_control()


func _tick_timed_locks(delta: float) -> void:
	if _timed_locks.is_empty():
		return

	var was_locked := is_locked
	var expired_reasons: Array[StringName] = []

	for reason: StringName in _timed_locks:
		_timed_locks[reason] -= delta
		if _timed_locks[reason] <= 0.0:
			expired_reasons.append(reason)

	for reason in expired_reasons:
		_timed_locks.erase(reason)

	_emit_if_changed(was_locked)


func add_lock(reason: StringName) -> void:
	var was_locked := is_locked
	_locks[reason] = true
	_emit_if_changed(was_locked)


func remove_lock(reason: StringName) -> void:
	var was_locked := is_locked
	_locks.erase(reason)
	_timed_locks.erase(reason)
	_emit_if_changed(was_locked)


func lock_for(reason: StringName, time: float) -> void:
	if time <= 0.0:
		return
	var was_locked := is_locked
	_timed_locks[reason] = maxf(_timed_locks.get(reason, 0.0), time)
	_emit_if_changed(was_locked)


func clear_all_locks() -> void:
	var was_locked := is_locked
	_locks.clear()
	_timed_locks.clear()
	_emit_if_changed(was_locked)


func _emit_if_changed(was_locked: bool) -> void:
	if was_locked != is_locked:
		lock_changed.emit(is_locked)


@abstract func update_control() -> void