struct P {
	x int
	y int
}

fn (a P) == (b P) bool {
	return a.x == b.x
}

struct S {
	p P
}

fn differs[T](a T, b T) {
	$for f in T.fields {
		println(a.$(f.name) != b.$(f.name))
	}
}

fn main() {
	differs(S{P{1, 2}}, S{P{1, 3}})
	differs(S{P{1, 2}}, S{P{2, 2}})
}
