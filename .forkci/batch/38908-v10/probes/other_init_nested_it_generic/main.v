fn run[T](xs []T) [][]T {
	return [][]T{len: 2, init: xs.map(it + it)}
}

fn main() {
	println(run([10, 20]))
}
