struct Point {
	x int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

const name = if Point{1} == Point{1} { 'same' } else { 'other' }

fn main() {
	println(name)
}
