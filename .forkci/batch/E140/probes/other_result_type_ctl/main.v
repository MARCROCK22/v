import lib

struct Time {
	n int
}

struct MyPoint {
pub:
	x int
}

fn (a Time) - (b Time) MyPoint {
	return MyPoint{a.n - b.n}
}

fn main() {
	println(lib.f(Time{5}, Time{2}))
}
