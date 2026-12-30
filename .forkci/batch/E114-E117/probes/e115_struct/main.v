struct Point {
	x int
}

type MaybePoint = ?Point

fn show(o MaybePoint) {
	if o != none {
		println(o)
	}
}

fn main() {
	show(MaybePoint(Point{5}))
}
