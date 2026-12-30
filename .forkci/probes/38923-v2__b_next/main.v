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

fn main() {
	for s in Iter{2} {
		println(s)
	}
}
