struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

fn sums[T](w W, xs []T) []int {
	return xs.map(|x| w.of(y))
}

fn main() {
	println(sums(W{1}, [1]))
}
