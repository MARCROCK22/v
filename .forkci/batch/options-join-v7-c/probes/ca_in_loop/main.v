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
		mut n := 0
		for i in 0 .. 3 {
			a = Point{i}
			h := fn [a, i] () int {
				return px(a) * 10 + i
			}
			n += h()
		}
		return n
	}
	mut p := ?Point(Point{1})
	println(f(mut p))
}
