fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

struct V { n int }
fn (a V) < (b V) bool { return show(a.n) < show(b.n) }
fn main() {
	mut a := [V{3}, V{1}]
	a.sort()
	println(a.map(it.n))
}
