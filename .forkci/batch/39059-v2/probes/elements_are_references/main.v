struct Receiver {
	n int = 7
}

struct Point {
	x int
}

fn (r Receiver) show[T](list ...&T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	a := &Point{1}
	println(r.show(a, a))
}
