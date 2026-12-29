struct P {
	x int
}

fn (a P) < (b P) bool {
	return a.x > b.x
}

struct S {
	p P
}

fn less[T](a T, b T) {
	$for f in T.fields {
		println(a.$(f.name) < b.$(f.name))
		println(a.$(f.name) > b.$(f.name))
		println(a.$(f.name) <= b.$(f.name))
	}
}

fn main() {
	less(S{P{2}}, S{P{1}})
}
