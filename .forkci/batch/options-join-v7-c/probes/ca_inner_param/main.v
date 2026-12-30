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
		g := fn (mut b ?Point) int {
			h := fn [b] () int {
				return px(b)
			}
			return h()
		}
		return g(mut a)
	}
	mut p := ?Point(Point{1})
	println(f(mut p))
}
