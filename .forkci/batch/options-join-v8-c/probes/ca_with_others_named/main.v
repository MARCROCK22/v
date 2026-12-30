struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn main() {
	mut p := ?Point(Point{1})
	mut l := [1, 2]
	println(f(mut p, 10, mut l))
}

fn f(mut a ?Point, n int, mut l []int) int {
	h := fn [a, n, l] () int {
		return px(a) + n + l.len
	}
	l << 1
	return h()
}
