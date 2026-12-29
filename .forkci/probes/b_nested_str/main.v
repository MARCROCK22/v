fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

struct V { n int }
fn (a V) str() string { return show(a.n) }
struct O { v V  m map[string]V }
fn main() {
	println(O{V{3}, {'a': V{4}}})
	x := ?V(V{2})
	println(x)
	dump(V{9})
}
