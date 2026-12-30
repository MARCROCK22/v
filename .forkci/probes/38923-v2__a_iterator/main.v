fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct Iter {
mut:
	left int
}

fn (mut i Iter) next() ?string {
	if i.left == 0 {
		return none
	}
	i.left--
	return show(i.left)
}

fn (a V) == (b V) bool {
	mut x := ''
	for s in Iter{a.n} {
		x += s
	}
	mut y := ''
	for s in Iter{b.n} {
		y += s
	}
	return x == y
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
