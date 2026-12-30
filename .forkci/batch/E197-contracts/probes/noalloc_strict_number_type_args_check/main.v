type Meters = int

fn (c Meters) num[T](x T) int {
	return int(x) + 1
}

fn (c Meters) plain(x int) int {
	return x + 1
}

@[noalloc: strict]
fn total(c Meters) int {
	return c.num[int](5)
}

fn main() {
	println(total(Meters(3)))
}
