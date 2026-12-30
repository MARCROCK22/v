fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	$if linux || windows || macos {
		return show(a.n) == show(b.n)
	} $else {
		return a.n == b.n
	}
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
