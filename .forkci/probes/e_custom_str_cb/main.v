fn show[T](value T) string {
	return 'show ${value}'
}
struct Amount {
	n int
}
fn (a Amount) str() string { return show(a.n) }
struct Hold {
	cb fn () string = fn () string { return 'v ${Amount{4}}' }
}
fn main() {
	h := Hold{}
	println(h.cb())
}
