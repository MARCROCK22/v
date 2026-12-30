import lib

struct Time {
	n int
}

struct Point {
pub:
	x int
}

fn (a Time) - (b Time) Point {
	return Point{a.n - b.n}
}

fn main() {
	println(lib.f(Time{5}, Time{2}))
}
