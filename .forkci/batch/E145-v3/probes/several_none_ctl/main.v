fn pick[T](a ?T, b ?T, limit ?int, last T) string {
	first := a or { T(last) }
	second := b or { T(last) }
	n := limit or { -1 }
	return '${first} ${second} ${n}'
}

fn main() {
	println(pick[int](none, none, none, 3))
	println(pick[int](1, none, none, 3))
	println(pick[string](none, 'b', 2, 'c'))
}
