struct Holder[T] {
	func T
	n    int
}

fn (h Holder[T]) count() int {
	return h.n
}

struct Empty[T] {
	n int
}

fn (e Empty[T]) name() string {
	return T.name
}

fn main() {
	println(Empty{
		n: 1
	}.name())
}
