struct Box[T] {
	v T
	n int
}

fn (a Box[T]) == (b Box[T]) bool {
	return a.v == b.v
}

struct App {
	i Box[int]
	s Box[string]
	a []Box[int]
}

fn same[T](a T, b T) bool {
	return a == b
}

fn main() {
	// USED: _ = Box[int]{1, 1} == Box[int]{2, 1}
	x := App{Box[int]{1, 1}, Box[string]{'a', 1}, [Box[int]{1, 1}]}
	y := App{Box[int]{1, 2}, Box[string]{'a', 2}, [Box[int]{1, 2}]}
	$for f in App.fields {
		r0 := x.$(f.name) == y.$(f.name)
		println('${f.name} ${r0}')
	}
	println(same(x.i, y.i))
	println(x == y)
}
