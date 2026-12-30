struct Point {
	x int
}

fn main() {
	p := Point{1}
	println(p[0..1])
}
