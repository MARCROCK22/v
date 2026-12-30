fn describe[T](count ?int, name T) string {
	n := count or { return '${name}: unknown' }
	return '${name}: ${n}'
}

fn main() {
	println(describe[bool](none, true))
	println(describe[string](none, 'a'))
	println(describe[u8](7, u8(1)))
}
