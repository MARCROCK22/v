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
fn main() {
	a := Amount{1}
	b := Amount{2}
	f := fn [a, b] () string {
		return (a + b).text()
	}
	println(f())
}
