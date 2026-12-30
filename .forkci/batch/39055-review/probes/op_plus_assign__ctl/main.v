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
	mut a := Amount{'1'}
	a += Amount{'2'}
	println(a.text())
}
