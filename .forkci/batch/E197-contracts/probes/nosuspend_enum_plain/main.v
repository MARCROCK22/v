enum Color {
	red
	green
}

fn (c Color) num[T](x T) int {
	return int(x) + 1
}

fn (c Color) plain(x int) int {
	return x + 1
}

@[nosuspend]
fn total(c Color) int {
	return c.plain(5)
}

fn main() {
	println(total(Color.green))
}
