struct Box[T] {
	v T
}

fn (b Box[T]) with[U](u U) string {
	return '${b.v}${u}'
}

fn (b Box[T]) unused[U](u U) U {
	return u
}

fn (b Box[T]) unused_plain() int {
	return 1
}

fn Box.unused_static[T]() int {
	return int(sizeof(T))
}

fn each[T](xs []T, f fn (T) string) []string {
	return xs.map(f(it))
}

fn unused[T](xs []T) []T {
	return xs
}

fn main() {
	println(Box[int]{1}.with('a'))
	println(each([1, 2], fn (i int) string {
		return 'v${i}'
	}))
}
