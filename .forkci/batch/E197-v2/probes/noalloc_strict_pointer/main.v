struct Point {
	n int
}

fn (p Point) num[T](x T) int {
	return int(x) + p.n
}

@[noalloc: strict]
fn total(p &Point) int {
	return p.num[int](5)
}

fn main() {
	println(total(&Point{2}))
}
