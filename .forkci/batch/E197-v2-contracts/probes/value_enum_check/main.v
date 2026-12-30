enum Color {
	red
	green
}

fn (c Color) num[T](x T) int {
	return int(x) + 1
}

@[noalloc]
fn total(c Color) int {
	f := c.num[int]
	return f(5)
}

fn main() {
	println(total(Color.green))
}
