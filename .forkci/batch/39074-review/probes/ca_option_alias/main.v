struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

type MaybePoint = ?Point

fn main() {
	f := fn (mut a MaybePoint) int {
		h := fn [a] () int {
			v := a or { return -1 }
			return v.x
		}
		return h()
	}
	mut p := MaybePoint(Point{3})
	println(f(mut p))
}
