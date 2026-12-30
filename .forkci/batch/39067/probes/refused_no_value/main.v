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

fn make[T](x T) string {
	return Holder{
		n: 1
	}.count().str()
}

fn main() {
	println(make(2))
	println(make('a'))
}
