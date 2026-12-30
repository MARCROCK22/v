struct Amount {
	n int
}

fn (a Amount) + (b Amount) Amount {
	return Amount{a.n + b.n}
}

fn (a Amount) text() string {
	return 'amount ${a.n}'
}
fn main() {
	a := Amount{1}
	b := Amount{2}
	println((a + b).text())
}
