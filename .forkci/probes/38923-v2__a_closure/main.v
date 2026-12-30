fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	f := fn [a] () string {
		return show(a.n)
	}
	return f() == show(b.n)
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
