fn same[T](value T) T {
	return value
}
struct Amount {
	n int
}

fn (a Amount) == (b Amount) bool {
	return same(a.n) == same(b.n)
}

fn main() {
	a := Amount{1}
	b := Amount{2}
	println((a == b).str())
	println((a != b).str())
}
