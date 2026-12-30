fn describe(name string, count ?int) string {
	n := count or { return '${name}: unknown' }
	return '${name}: ${n}'
}

fn call[T](f fn (T, ?int) string, name T) string {
	return f(name, none)
}

fn main() {
	println(call(describe, 'a'))
}
