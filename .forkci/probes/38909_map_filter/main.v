fn run[T](xs []T) [][]T {
	one := fn [T](x T) []T {
		return [x]
	}
	return xs.map(one)
}

fn main() {
	println(run([1, 2]))
}
