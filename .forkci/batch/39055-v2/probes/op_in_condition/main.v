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
	if (a + b).text() == 'amount 3' {
		println('yes')
	}
}
