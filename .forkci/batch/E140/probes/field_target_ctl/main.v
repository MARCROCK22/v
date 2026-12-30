import lib

struct MyPoint {
pub:
	x int
}

fn (a MyPoint) + (b MyPoint) MyPoint {
	return MyPoint{a.x + b.x}
}

fn (a MyPoint) - (b MyPoint) MyPoint {
	return MyPoint{a.x - b.x}
}

fn main() {
	mut s := lib.Sum[MyPoint]{MyPoint{1}}
	s.add(MyPoint{2})
	println(s.total.x)
}
