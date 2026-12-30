fn describe[T](name T, count ?int) string {
	n := count or { return '${name}: unknown' }
	return '${name}: ${n}'
}

fn main() {
	println(describe('apples', 3))
	println(describe[string]('pears', none))
}
