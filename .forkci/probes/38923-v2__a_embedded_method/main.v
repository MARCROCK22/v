fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	Base
}

struct Base {
	n int
}

fn (b Base) text() string {
	return show(b.n)
}

fn (a V) == (b V) bool {
	return a.text() == b.text()
}

fn main() {
	one := V{Base{1}}
	versions := [V{Base{3}}, V{Base{1}}]
	println(one in versions)
	println(V{Base{2}} in versions)
}
