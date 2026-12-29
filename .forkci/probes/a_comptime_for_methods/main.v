fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) text() string {
	return show(v.n)
}

fn (a V) == (b V) bool {
	mut x := ''
	mut y := ''
	$for method in V.methods {
		$if method.name == 'text' {
			x += a.$method()
			y += b.$method()
		}
	}
	return x == y
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
