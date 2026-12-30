fn same(value string) string {
	return value
}
struct Amount {
	n string
}
fn (a Amount) + (b Amount) Amount {
	return Amount{same(a.n + b.n)}
}
fn (a Amount) text() string {
	return a.n
}
fn main() {
	a := Amount{'1'}
	b := Amount{'2'}
	println((if arguments().len > 0 { a + b } else { a }).text())
}
