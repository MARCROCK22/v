struct Shop {
	name string
}

fn (s Shop) describe[T](name T, count ?int) string {
	n := count or { return '${s.name} ${name}: unknown' }
	return '${s.name} ${name}: ${n}'
}

fn (s Shop) value_or[T](value ?T, fallback T) T {
	return value or { fallback }
}

fn main() {
	s := Shop{'s'}
	println(s.describe[string]('a', none))
	println(s.value_or[int](none, 3))
	println(s.value_or[string](none, 'a'))
}
