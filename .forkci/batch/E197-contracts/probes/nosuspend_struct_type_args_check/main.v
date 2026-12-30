struct Point {
	x int
}

fn (c Point) num[T](x T) int {
	return int(x) + 1
}

fn (c Point) plain(x int) int {
	return x + 1
}

@[nosuspend]
fn total(c Point) int {
	return c.num[int](5)
}

fn main() {
	println(total(Point{}))
}
