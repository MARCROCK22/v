fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct Options {
	text string = build()
}

fn build() string {
	return show(5)
}

fn (a V) == (b V) bool {
	return Options{}.text + a.n.str() == 'show 5' + b.n.str()
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
