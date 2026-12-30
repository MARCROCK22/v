struct Point {
	x int
}

fn (p Point) str() string {
	return 'point ${p.x}'
}

fn show(x &Point) {
	println(*x)
	println('${*x}')
}

fn main() {
	x := Point{7}
	show(&x)
}
