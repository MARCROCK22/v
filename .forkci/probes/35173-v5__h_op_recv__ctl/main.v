fn show[T](value T) string {
	return 'show ${value}'
}
struct V {
	n int
}
fn (a V) + (b V) V { return V{show(a.n + b.n).all_after(' ').int()} }
fn (a V) text() string { return 'v' + a.n.str() }
fn main() {
	_ := show(u8(9))
	a := V{1}
	b := V{2}
	println((a + b).text())
}
