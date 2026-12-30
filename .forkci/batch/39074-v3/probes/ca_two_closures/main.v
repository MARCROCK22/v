struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn main() {
	f := fn (mut a ?Point) int {
		h := fn [a] () int {
			return px(a)
		}
		a = Point{9}
		g := fn [a] () int {
			return px(a)
		}
		return h() * 100 + g()
	}
	mut p := ?Point(Point{1})
	println(f(mut p))
	println(px(p))
}
