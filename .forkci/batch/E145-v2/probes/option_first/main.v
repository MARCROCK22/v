fn describe[T](count ?int, name T) string {
	n := count or { return '${name}: unknown' }
	return '${name}: ${n}'
}

fn main() {
	println(describe(none, true))
	println(describe(none, 'a'))
	println(describe(7, u8(1)))
}
