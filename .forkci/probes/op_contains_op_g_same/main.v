fn show[T](value T) string {
	return "show ${value}"
}

struct V { n int }
fn (a V) == (b V) bool { return show(a.n) == show(b.n) }
fn main() {
	println(show(5))
	a := [V{3}, V{1}]
	println(a.contains(V{3}))
}
