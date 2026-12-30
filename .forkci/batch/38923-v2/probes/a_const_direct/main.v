fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

const prefix = show(7)

fn (a V) == (b V) bool {
	return prefix + a.n.str() == prefix + b.n.str()
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
