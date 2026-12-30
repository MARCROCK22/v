fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn try_text(v V) !string {
	if v.n > 100 {
		return error('no')
	}
	return show(v.n)
}

fn (a V) == (b V) bool {
	x := try_text(a) or { return false }
	y := try_text(b) or { return false }
	return x == y
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
