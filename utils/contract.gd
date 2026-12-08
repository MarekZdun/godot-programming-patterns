class_name Contract
extends RefCounted


static func missing(
		object: Object,
		methods: Array[StringName],
		signals: Array[StringName] = []) -> PackedStringArray:
	var result := PackedStringArray()
	for method in methods:
		if not object.has_method(method):
			result.append("method %s" % method)
	for signal_name in signals:
		if not object.has_signal(signal_name):
			result.append("signal %s" % signal_name)
	return result