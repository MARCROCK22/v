struct V {
	n int
}

fn (a V) == (b V) bool {
	m := {
		'a': a.n
	}
	return m['a'] == b.n
}

fn main() {
	println(V{1} in [V{1}])
	println(V{1} in [V{2}])
}
