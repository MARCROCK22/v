struct Point {
	x int
}

fn main() {
	mut points := [Point{3}]
	for mut p in points {
		f := fn [p] () &Point {
			return p
		}
		q := f()
		println(q.x)
	}
}
