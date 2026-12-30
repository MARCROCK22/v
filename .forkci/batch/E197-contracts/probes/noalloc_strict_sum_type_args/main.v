type Shape = bool | int

fn (c Shape) num[T](x T) int {
	return int(x) + 1
}

fn (c Shape) plain(x int) int {
	return x + 1
}

@[noalloc: strict]
fn total(c Shape) int {
	return c.num[int](5)
}

fn main() {
	println(total(Shape(3)))
}
