struct Pair[K, V] {
	key   K
	value V
}
struct Item {
	size int = Pair{key: 'a', value: 4}.value
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
