fn join[K, V](key K, value ?V, fallback V, note ?string) string {
	v := value or { fallback }
	n := note or { 'no note' }
	return '${key} ${v} ${n}'
}

fn main() {
	println(join[string, int]('a', none, 3, none))
	println(join[int, string](1, none, 'b', 'c'))
	println(join[int, bool](1, false, true, none))
}
