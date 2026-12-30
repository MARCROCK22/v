fn twice(n int) int {
	return n * 2
}

fn maybe(n int) ?int {
	return if n > 0 { n } else { none }
}

fn call(println fn (int) int) int {
	return maybe(-1) or { println(4) }
}

fn main() {
	x := call(twice)
	assert x == 8
}
