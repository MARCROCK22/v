fn same[T](value T) T {
	return value
}
struct Item {
mut:
	n int = same(4)
}

fn main() {
	mut items := map[string]Item{}
	items['a'].n++
	println(items['a'].n)
}
