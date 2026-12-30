import math.big

fn show[T](value T) string {
	return 'show ${value}'
}

struct Integer {
	n int
}

fn (a Integer) < (b Integer) bool {
	return show(a.n) < show(b.n)
}

fn main() {
	mut versions := [Integer{3}, Integer{1}]
	versions.sort()
	println(versions[0].n)
	println(big.integer_from_int(3))
}
