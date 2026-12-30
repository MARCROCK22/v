struct Box[T] {
	value T
	n     int
}

struct Pair[A, B] {
	a A
	b B
}

fn (b Box[T]) get() int {
	return b.n
}

fn main() {
	$for m in Box[map[string]int].methods {
		println(m.name)
	}
	println('end')
}
