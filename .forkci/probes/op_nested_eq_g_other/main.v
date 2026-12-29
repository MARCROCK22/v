fn show[T](value T) string {
	return "show ${value}"
}

struct V { n int }
fn (a V) == (b V) bool { return show(a.n) == show(b.n) }
struct O { v V }
fn main() {
	println(show('x'))
	println(O{V{1}} == O{V{1}})
}
