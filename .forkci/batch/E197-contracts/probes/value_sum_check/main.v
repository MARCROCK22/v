type Shape = bool | int

fn (c Shape) num[T](x T) int {
	return int(x) + 1
}

@[noalloc]
fn total(c Shape) int {
	f := c.num[int]
	return f(5)
}

fn main() {
	println(total(Shape(3)))
}
