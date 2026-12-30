fn join[K, V](key K, value ?V, fallback V, note ?string) string {
	v := value or { fallback }
	n := note or { 'no note' }
	return '${key} ${v} ${n}'
}

fn main() {
	println(join('a', none, 3, none))
	println(join(1, none, 'b', 'c'))
	println(join(1, false, true, none))
}
