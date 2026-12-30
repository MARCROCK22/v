fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

fn main() {
	x := {
		'a': V{1}
	}
	y := {
		'a': V{2}
	}
	println(x != y)
}
