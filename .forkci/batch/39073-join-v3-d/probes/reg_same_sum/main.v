fn same[T](a T, b T) string {
	_ = a
	_ = b
	return T.name
}

type Value = int | string

fn run[T](a T, b T) {
	if a is int {
		println(same(a, b))
		println(same(b, a))
	}
}

fn main() {
	run(Value(3), Value('a'))
}
