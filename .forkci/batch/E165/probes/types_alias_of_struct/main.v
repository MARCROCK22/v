import show

struct Point {
	x int
}

type Spot = Point

fn (s Spot) str() string {
	return 'spot ${s.x}'
}

fn main() {
	println(show.text(Spot(Point{2})))
}
