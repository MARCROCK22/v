import m

struct V {
	n int
}

fn (a V) == (b V) bool {
	return a.n == b.n
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
	println(m.V{1} in [m.V{1}])
}
