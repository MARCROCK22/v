struct Box[T] {
	k T
	n int
}

fn (a Box[T]) == (b Box[T]) bool {
	return a.k == b.k
}

struct App {
	v Box[int]
}

fn main() {
	x, y, z := App{Box[int]{1, 1}}, App{Box[int]{1, 2}}, App{Box[int]{2, 1}}
	println('${x.v == y.v} ${x.v != y.v} ${x.v == z.v} ${x.v != z.v}')
	$for f in App.fields {
		r0 := x.$(f.name) == y.$(f.name)
		r1 := x.$(f.name) != y.$(f.name)
		println('${r0} ${r1}')
	}
}
