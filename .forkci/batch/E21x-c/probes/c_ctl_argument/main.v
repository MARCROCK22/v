fn twice(n int) int {
	return n * 2
}

fn main() {
	i := 2
	values := [twice(i -1), 1]
	println(values)
}
