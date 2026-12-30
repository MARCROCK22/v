struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

fn (w W) name[U](_ U) string {
	return U.name
}

fn (w W) same[U](value U) U {
	return value
}

fn (w W) list[U](value U) []U {
	return [value]
}

fn run[T](w W, xs []T) int {
	mut sum := 0
	for x in xs {
		sum += w.of(w.same(x))
	}
	return sum
}

fn main() {
	println(run(W{1}, [1, 3]))
}
