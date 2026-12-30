struct Point {
	x int
}

fn (c Point) num[T](x T) int {
	return int(x) + 1
}

@[noalloc]
fn total(c Point) int {
	f := c.num[int]
	return f(5)
}

fn main() {
	println(total(Point{}))
}
