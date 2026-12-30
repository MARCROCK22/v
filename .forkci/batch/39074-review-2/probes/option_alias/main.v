struct Point {
	x int
}

type MaybePoint = ?Point

fn make(x int) MaybePoint {
	return Point{x}
}

fn main() {
	f := fn (mut a MaybePoint) int {
		h := fn [a] () int {
			v := a or { return -1 }
			return v.x
		}
		return h()
	}
	mut p := make(3)
	println(f(mut p))
}
