struct Box[T] {
	value T
	call  fn (int) int = fn (n int) int {
		return n + 1
	}
}

struct Item {
	size int = Box{value: 4}.call(6)
}

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
