fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn text_of(v V) string {
	return show(v.n)
}

fn apply(f fn (V) string, v V) string {
	return f(v)
}

fn (a V) == (b V) bool {
	return apply(text_of, a) == apply(text_of, b)
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
