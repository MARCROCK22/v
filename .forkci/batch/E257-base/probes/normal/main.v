struct Point {
	x int
}

fn f(x int) {
	mut p := Point{}
	p.x = 3
	println(p.x)
	println(x)
}

fn main() {
	f(1)
}
