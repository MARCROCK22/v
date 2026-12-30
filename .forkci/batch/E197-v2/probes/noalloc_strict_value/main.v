struct Point {
	n int
}

fn (p Point) num[T](x T) int {
	return int(x) + p.n
}

@[noalloc: strict]
fn total(p Point) int {
	f := p.num[int]
	return f(5)
}

fn main() {
	println(total(Point{2}))
}
