struct Dot {
	n int
	s string
}

fn (l &Dot) == (r &Dot) bool {
	return l.n % 10 == r.n % 10
}

struct App {
	v Dot
	a []Dot
	o ?Dot
}

fn same[T](a T, b T) bool {
	return a == b
}

fn mk(n int) Dot {
	return Dot{n, '${n}'}
}

fn app(n int) App {
	return App{mk(n), [mk(n)], mk(n)}
}

fn main() {
	// USED: _ = mk(1) == mk(2)
	x, y, z := app(2), app(12), app(13)
	$for f in App.fields {
		r0 := x.$(f.name) == y.$(f.name)
		r1 := x.$(f.name) != y.$(f.name)
		r2 := x.$(f.name) == z.$(f.name)
		println('${f.name} ${r0} ${r1} ${r2}')
	}
	println(same(mk(2), mk(12)))
	println(x == y)
}
