struct Point {
	n int
}

fn (p Point) num[T](x T) int {
	return int(x) + p.n
}

struct Outer {
	p Point
}

@[noalloc: strict]
fn total(o Outer) int {
	return o.p.num[int](5)
}

fn main() {
	println(total(Outer{Point{2}}))
}
