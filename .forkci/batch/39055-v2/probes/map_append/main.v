fn same[T](value T) T {
	return value
}
struct Item {
mut:
	list []int = [same(4)]
}

fn main() {
	mut items := map[string]Item{}
	items['a'].list << 5
	println(items['a'].list)
}
