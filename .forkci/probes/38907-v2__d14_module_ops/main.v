import lib

struct App {
	p lib.Point
	h lib.Has
	a []lib.Point
}

fn same[T](a T, b T) bool {
	return a == b
}

fn main() {
	// USED: _ = lib.Point{1, 1} == lib.Point{2, 1}
	x := App{lib.Point{1, 1}, lib.Has{lib.Point{1, 1}}, [lib.Point{1, 1}]}
	y := App{lib.Point{1, 2}, lib.Has{lib.Point{1, 2}}, [lib.Point{1, 2}]}
	$for f in App.fields {
		r0 := x.$(f.name) == y.$(f.name)
		println('${f.name} ${r0}')
	}
	println(same(x.p, y.p))
	println(lib.same(x.p, y.p))
	println(lib.fields(x, y))
}
