fn show[T](value T) string {
	return "show ${value}"
}

struct V { n int }
fn (a V) str() string { return show(a.n) }
fn main() {
	println({'a': V{4}})
	x := ?V(V{2})
	println(x)
}
