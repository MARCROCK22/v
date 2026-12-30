struct Point {
	x int
}

fn read(p &Point) int {
	return p.x
}

fn main() {
	mut points := [Point{3}]
	for mut p in points {
		f := fn [p] () int {
			return read(p)
		}
		println(f())
	}
}
