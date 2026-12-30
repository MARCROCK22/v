fn pick[T](a ?T, b ?T, limit ?int, last T) string {
	first := a or { T(last) }
	second := b or { T(last) }
	n := limit or { -1 }
	return '${first} ${second} ${n}'
}

fn main() {
	println(pick(none, none, none, 3))
	println(pick(1, none, none, 3))
	println(pick(none, 'b', 2, 'c'))
}
