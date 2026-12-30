import left
import right

type Any = left.Shape | right.Shape

struct Square {
	w int
}

fn (s Square) area() int {
	return s.w * s.w
}

struct Named {
	n string
}

fn (n Named) name() string {
	return n.n
}

fn show(a Any) string {
	return match a {
		left.Shape { 'area ${a.area()}' }
		right.Shape { 'name ${a.name()}' }
	}
}

fn main() {
	println(show(left.Shape(Square{3})))
	println(show(right.Shape(Named{'n'})))
}
