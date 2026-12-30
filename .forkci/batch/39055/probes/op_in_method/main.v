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
fn (a Amount) twice() string {
	return (a + a).text()
}

fn main() {
	println(Amount{2}.twice())
}
