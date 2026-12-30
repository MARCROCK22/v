fn same[T](value T) T {
	return value
}
struct Amount {
	n int
}

fn (a Amount) + (b Amount) Amount {
	return Amount{same(a.n + b.n)}
}

fn (a Amount) text() string {
	return 'amount ${a.n}'
}
struct Pair {
	left  Amount
	right Amount
}

fn main() {
	p := Pair{Amount{1}, Amount{2}}
	println((p.left + p.right).text())
}
