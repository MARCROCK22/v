fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

@[params]
struct Options {
	text string = show(5)
}

fn text_of(o Options) string {
	return o.text
}

fn (a V) == (b V) bool {
	return text_of() + a.n.str() == 'show 5' + b.n.str()
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
