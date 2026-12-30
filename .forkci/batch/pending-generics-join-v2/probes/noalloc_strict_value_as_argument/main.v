struct Point {
	n int
}

fn (p Point) num[T](x T) int {
	return int(x) + p.n
}

fn use(f fn (int) int) int {
	return f(5)
}

@[noalloc: strict]
fn total(p Point) int {
	return use(p.num[int])
}

fn main() {
	println(total(Point{2}))
}
