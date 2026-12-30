type Count = ?int

fn describe[T](name T, count Count) string {
	n := count or { return '${name}: unknown' }
	return '${name}: ${n}'
}

fn main() {
	println(describe[string]('a', none))
}
