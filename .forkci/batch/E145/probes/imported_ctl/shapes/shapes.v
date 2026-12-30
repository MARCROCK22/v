module shapes

pub fn describe[T](name T, count ?int) string {
	n := count or { return '${name}: unknown' }
	return '${name}: ${n}'
}

pub fn value_or[T](value ?T, fallback T) T {
	return value or { fallback }
}

pub fn wrapped(name string) string {
	return value_or[string](none, name) + ' ' + describe[string](name, none)
}
