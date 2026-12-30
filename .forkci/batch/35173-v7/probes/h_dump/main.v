fn show[T](value T) string {
	return 'show ${value}'
}
struct Amount {
	n int
}
fn (a Amount) str() string { return show(a.n) }
fn main() {
	x := dump(Amount{4})
	println(x.n)
}
