struct Receiver {
	n int = 7
}

struct Point {
	x int
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list.len} ${list[0].x}'
}

fn main() {
	r := Receiver{}
	println(r.show(Point{4}, Point{5}))
}
