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

fn of[U](value U) int {
	return int(value)
}

fn same[U](value U) U {
	return value
}

fn run[T](w W, x T) int {
	return of(same(x)) + w.n
}

fn main() {
	println(run(W{1}, 3))
}
