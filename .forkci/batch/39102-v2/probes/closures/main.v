@[generated]
module main

struct generic {
	n int
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn apply[T, U](x T, f fn (T) U) U {
	return f(x)
}

fn mapped[T, U](xs []T, f fn (T) U) []U {
	mut out := []U{cap: xs.len}
	for x in xs {
		out << f(x)
	}
	return out
}

fn number(x generic) int {
	return x.n * 10
}

fn main() {
	println(apply(make(2), number))
	println(apply(make(3), fn (x generic) string {
		return 'n=${x.n}'
	}))
	println(mapped([make(4), make(5)], number))
	println(mapped([6, 7], make).len)
}
