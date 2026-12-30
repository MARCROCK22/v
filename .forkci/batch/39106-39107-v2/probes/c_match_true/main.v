struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}


const first = Point{1, 0}
const second = Point{2, 0}
const third = Point{1, 5}

const x = match true {
	first == second { 'two' }
	first == third { 'one' }
	else { 'none' }
}

fn main() {
	println(x)
}
