fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn text_of(v V) string {
	return show(v.n)
}

fn (a V) == (b V) bool {
	f := fn [a] () string {
		return text_of(a)
	}
	return f() == text_of(b)
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
