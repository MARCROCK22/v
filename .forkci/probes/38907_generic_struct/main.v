struct Box[T] {
	v T
	n int
}

fn (a Box[T]) == (b Box[T]) bool {
	return a.v == b.v
}

struct S {
	b Box[string]
}

fn same[T](a T, b T) {
	$for f in T.fields {
		println(a.$(f.name) == b.$(f.name))
	}
}

fn main() {
	same(S{Box[string]{'a', 1}}, S{Box[string]{'a', 2}})
	same(S{Box[string]{'a', 1}}, S{Box[string]{'b', 1}})
}
