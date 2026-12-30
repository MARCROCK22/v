struct Point {
	x int
	y int
}


const size = 3

const x = match size {
	3 { Point{1, 2} }
	else { Point{3, 4} }
}

fn main() {
	println(x.y)
}
