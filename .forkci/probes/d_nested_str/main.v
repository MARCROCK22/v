fn show[T](value T) string {
	return "show ${value}"
}

struct V { n int }
fn (a V) str() string { return show(a.n) }
struct O { v V }
fn main() {
	println(O{V{3}})
}
