struct Point {
	x int
}

fn f[T](x T) {
	mut p := Point{}
	p.x = 3
	println(p.x)
	println(x)
}

fn main() {
	f(1)
}
