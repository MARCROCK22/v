struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

fn apply[A, B](xs []A, f fn (A) B) []B {
	mut out := []B{}
	for x in xs {
		out << f(x)
	}
	return out
}

fn sums[T](w W, xs []T) []int {
	return apply(xs, |x| w.of(y))
}

fn main() {
	println(sums(W{1}, [1]))
}
