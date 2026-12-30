import math.big

fn show[T](value T) string {
	return 'show ${value}'
}

struct Integer {
	n int
}

fn (a Integer) == (b Integer) bool {
	return show(a.n) == show(b.n)
}

fn main() {
	versions := [Integer{3}, Integer{1}]
	println(Integer{1} in versions)
	println(big.integer_from_int(3))
}
